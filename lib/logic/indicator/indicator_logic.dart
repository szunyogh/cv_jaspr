import 'dart:async';

import 'package:cv_jaspr/core/browser.dart';
import 'package:cv_jaspr/core/config.dart';
import 'package:cv_jaspr/core/dialog_steps.dart';
import 'package:cv_jaspr/effects/dodger.dart';
import 'package:cv_jaspr/effects/particles.dart';
import 'package:cv_jaspr/effects/sfx.dart';
import 'package:cv_jaspr/logic/base.dart';
import 'package:cv_jaspr/logic/indicator/indicator_state.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import 'package:universal_web/web.dart' as web;

final indicatorLogic = NotifierProvider<IndicatorLogic, IndicatorState>(IndicatorLogic.new);

class IndicatorLogic extends BaseLogic<IndicatorState> {
  final _sfx = Sfx();
  final _confetti = ConfettiLayer();
  final _sobs = SobLayer();
  late final Dodger _dodger = Dodger(onChange: _syncDodgerStyle);
  late final _HeartbreakDirector _heartbreak = _HeartbreakDirector(
    sfx: _sfx,
    sobs: _sobs,
    schedule: _later,
  );

  final _timers = <Timer>[];
  bool _isAccepting = false;
  bool _isDisposed = false;

  @override
  IndicatorState build() {
    ref.onDispose(_cleanup);

    if (kIsWeb) {
      _sfx.listenForUnlock();
      _dodger.attach();
    }

    return const IndicatorState();
  }

  void _cleanup() {
    _isDisposed = true;
    for (final timer in _timers) {
      timer.cancel();
    }
    _timers.clear();
    _dodger.dispose();
    _sfx.dispose();
    _confetti.detach();
    _sobs.detach();
  }

  void _syncDodgerStyle() {
    if (_isDisposed) return;
    changeState((current) => current.copyWith(dodgerStyle: _dodger.style));
  }

  void _later(Duration delay, void Function() action) {
    _timers.add(
      Timer(delay, () {
        if (!_isDisposed) action();
      }),
    );
  }

  void close() {
    if (!state.isOpen) return;
    changeState((current) => current.copyWith(isOpen: false));
  }

  void open() {
    if (state.isOpen) return;
    changeState((current) => current.copyWith(isOpen: true));
  }

  void handleEscape() {
    if (state.isOpen) close();
  }

  void openHiringDialog() {
    if (!kIsWeb || _isDisposed) return;
    _dodger.reset(null);
    changeState(
      (current) => current.copyWith(
        step: 0,
        isHiringOpen: true,
        dodgerStyle: _dodger.style,
      ),
    );
    _sfx.pop();
  }

  void closeHiringDialog() {
    final gaveUp = state.isHiringOpen && dialogSteps[state.step].close != null;
    _dodger.reset(null);
    changeState(
      (current) => current.copyWith(
        isHiringOpen: false,
        dodgerStyle: _dodger.style,
      ),
    );
    if (gaveUp) _heartbreak.play();
  }

  void nextStep() {
    _sfx.nope();
    final nextIndex = state.step + 1;
    final nextDialog = dialogSteps[nextIndex];

    _dodger.prepareForStep(nextDialog.dodge);
    changeState(
      (current) => current.copyWith(
        step: nextIndex,
        dodgerStyle: _dodger.style,
      ),
    );

    _later(soundDelay, nextDialog.close != null ? _sfx.sad : _sfx.pop);
  }

  void onNoEnter(web.Event event) => _dodger.onPointerEnter(event);

  void onNoLeave(web.Event _) => _dodger.onPointerLeave();

  void onNoDown(web.Event event) => _dodger.onPointerDown(event);

  void toggleMute() {
    _sfx.muted = !_sfx.muted;
    changeState((current) => current.copyWith(isMuted: _sfx.muted));
  }

  void accept() {
    if (_isAccepting) return;
    _isAccepting = true;

    closeHiringDialog();
    _sfx.yes();
    _confetti.fire();

    _later(mailDelay, () {
      openMailClient();
      _isAccepting = false;
    });
  }
}

class _HeartbreakDirector {
  _HeartbreakDirector({
    required this.sfx,
    required this.sobs,
    required this.schedule,
  });

  final Sfx sfx;
  final SobLayer sobs;
  final void Function(Duration delay, void Function() action) schedule;

  bool _isPlaying = false;

  Future<void> play() async {
    if (_isPlaying) return;
    _isPlaying = true;

    try {
      if (prefersReducedMotion()) {
        await _playReducedMotion();
        return;
      }
      await _playFullSequence();
    } finally {
      _isPlaying = false;
    }
  }

  Future<void> _playReducedMotion() async {
    sfx.quake();
    await _pause(heartQuake);
    sfx.crack();
    schedule(const Duration(milliseconds: 350), sfx.cry);
  }

  Future<void> _playFullSequence() async {
    _setHeartPhase('pop');
    sfx.pop();
    await _pause(heartPop);

    _setHeartPhase('quake');
    sfx.quake();
    await _pause(heartQuake);

    sfx.crack();
    sobs.burst();
    schedule(const Duration(milliseconds: 350), sfx.cry);

    _setHeartPhase('fall');
    await _pause(heartFall);

    _setHeartPhase(null);
  }

  Future<void> _pause(Duration duration) {
    final completer = Completer<void>();
    schedule(duration, completer.complete);
    return completer.future;
  }

  void _setHeartPhase(String? phase) {
    web.document.getElementById('heartbreak')?.className = phase == null ? 'heartbreak' : 'heartbreak $phase';
  }
}
