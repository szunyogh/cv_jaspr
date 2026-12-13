import 'dart:async';
import 'dart:math';

import 'package:cv_jaspr/core/browser.dart';
import 'package:cv_jaspr/core/config.dart';
import 'package:universal_web/web.dart' as web;

import 'package:cv_jaspr/utils/pointer_coords_stub.dart'
    if (dart.library.js_interop) 'package:cv_jaspr/utils/pointer_coords_web.dart';

class Dodger {
  Dodger({required this.onChange});

  final void Function() onChange;
  final _rng = Random();
  final _subs = <StreamSubscription<web.Event>>[];

  int _remainingDodges = 0;
  bool _isCoolingDown = false;
  double _offsetX = 0;
  double _offsetY = 0;

  double _pointerX = -1;
  double _pointerY = -1;
  bool _isArmed = false;

  Timer? _cooldownTimer;
  Timer? _armTimer;

  String? get style {
    final parts = <String>[
      if (_offsetX != 0 || _offsetY != 0) 'transform: translate(${_offsetX}px, ${_offsetY}px)',
      if (_isCoolingDown) 'pointer-events: none',
    ];
    return parts.isEmpty ? null : parts.join('; ');
  }

  void attach() {
    _subs.addAll([
      onEvent<web.PointerEvent>(web.window, 'pointermove').listen(_trackPointer),
      onEvent<web.PointerEvent>(web.window, 'pointerdown', capture: true).listen(_trackPointer),
    ]);
  }

  void reset(int? maxDodges) {
    _cooldownTimer?.cancel();
    _armTimer?.cancel();
    _remainingDodges = maxDodges ?? 0;
    _isCoolingDown = false;
    _offsetX = 0;
    _offsetY = 0;
    _isArmed = false;
  }

  void prepareForStep(int? maxDodges, {String buttonId = 'dlgNo'}) {
    reset(maxDodges);
    if (maxDodges == null) return;

    _isArmed = _pointerX >= 0;
    _armTimer = Timer(const Duration(milliseconds: 30), () {
      final btn = web.document.getElementById(buttonId);
      if (btn != null) _isArmed = _isUnderPointer(btn);
    });
  }

  void dispose() {
    _cooldownTimer?.cancel();
    _armTimer?.cancel();
    for (final sub in _subs) {
      sub.cancel();
    }
    _subs.clear();
  }

  void onPointerEnter(web.Event event, {String boxId = 'dlgBox'}) {
    if (_isArmed) return;
    _tryDodge(event, boxId: boxId);
  }

  void onPointerLeave() => _isArmed = false;

  void onPointerDown(web.Event event, {String boxId = 'dlgBox'}) {
    if (!_isArmed) return;
    _tryDodge(event, boxId: boxId);
    _isArmed = false;
  }

  void _trackPointer(web.PointerEvent event) {
    _pointerX = event.clientXDouble;
    _pointerY = event.clientYDouble;
  }

  bool _isUnderPointer(web.Element element) {
    final hit = web.document.elementFromPoint(_pointerX, _pointerY);
    return hit != null && (hit == element || element.contains(hit));
  }

  void _tryDodge(web.Event event, {required String boxId}) {
    final pointerEvent = event as web.PointerEvent;
    if (pointerEvent.pointerType != 'mouse' && pointerEvent.pointerType != 'pen') return;
    if (_remainingDodges <= 0 || _isCoolingDown) return;

    final box = web.document.getElementById(boxId);
    final button = event.currentTarget as web.Element?;
    if (box == null || button == null) return;

    final targetOffset = _computeEscapeOffset(
      pointerX: pointerEvent.clientXDouble,
      pointerY: pointerEvent.clientYDouble,
      boxRect: box.getBoundingClientRect(),
      btnRect: button.getBoundingClientRect(),
    );
    if (targetOffset == null) return;

    _offsetX = targetOffset.dx;
    _offsetY = targetOffset.dy;
    _remainingDodges--;
    _isCoolingDown = true;
    onChange();

    _cooldownTimer = Timer(dodgeCooldown, () {
      _isCoolingDown = false;
      onChange();
    });
  }

  ({double dx, double dy})? _computeEscapeOffset({
    required double pointerX,
    required double pointerY,
    required web.DOMRect boxRect,
    required web.DOMRect btnRect,
  }) {
    final baseLeft = boxRect.left - _offsetX;
    final baseTop = boxRect.top - _offsetY;

    final minX = dodgeViewportMargin - baseLeft;
    final maxX = viewportWidth() - dodgeViewportMargin - boxRect.width - baseLeft;
    final minY = dodgeViewportMargin - baseTop;
    final maxY = viewportHeight() - dodgeViewportMargin - boxRect.height - baseTop;
    if (maxX < minX || maxY < minY) return null;

    var candidateX = _offsetX;
    var candidateY = _offsetY;

    for (var i = 0; i < dodgeMaxTries; i++) {
      candidateX = minX + _rng.nextDouble() * (maxX - minX);
      candidateY = minY + _rng.nextDouble() * (maxY - minY);

      final jumpDistance = hypot(candidateX - _offsetX, candidateY - _offsetY);
      final landsUnderCursor = _hitsButtonAt(
        pointerX: pointerX,
        pointerY: pointerY,
        btnRect: btnRect,
        deltaX: candidateX - _offsetX,
        deltaY: candidateY - _offsetY,
      );

      if (jumpDistance > dodgeMinJump && !landsUnderCursor) break;
    }

    return (dx: candidateX, dy: candidateY);
  }

  bool _hitsButtonAt({
    required double pointerX,
    required double pointerY,
    required web.DOMRect btnRect,
    required double deltaX,
    required double deltaY,
  }) {
    final left = btnRect.left + deltaX - dodgeSafePadding;
    final right = left + btnRect.width + dodgeSafePadding * 2;
    final top = btnRect.top + deltaY - dodgeSafePadding;
    final bottom = top + btnRect.height + dodgeSafePadding * 2;

    return pointerX > left && pointerX < right && pointerY > top && pointerY < bottom;
  }
}

double hypot(double dx, double dy) => sqrt(dx * dx + dy * dy);
