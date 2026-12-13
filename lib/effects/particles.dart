import 'dart:async';
import 'dart:math';

import 'package:cv_jaspr/core/browser.dart';
import 'package:cv_jaspr/core/config.dart';
import 'package:universal_web/js_interop.dart';
import 'package:universal_web/web.dart' as web;

abstract class CanvasLayer {
  CanvasLayer(this.canvasId);

  final String canvasId;
  final Random rng = Random();

  web.HTMLCanvasElement? _canvas;
  web.CanvasRenderingContext2D? _ctx;
  int? _rafId;
  JSFunction? _onResize;

  web.CanvasRenderingContext2D get ctx => _ctx!;
  bool get isRunning => _rafId != null;

  ({double width, double height, double scale, bool isCompact}) get viewport {
    final w = viewportWidth();
    final h = viewportHeight();
    return (
      width: w,
      height: h,
      scale: (h / 800).clamp(0.7, 1.3).toDouble(),
      isCompact: w < 600,
    );
  }

  bool frame(double width, double height);

  bool ensureAttached() {
    if (_ctx == null) attach();
    return _ctx != null;
  }

  void attach() {
    final element = web.document.getElementById(canvasId);
    if (element == null) return;

    _canvas = element as web.HTMLCanvasElement;
    _ctx = _canvas!.getContext('2d') as web.CanvasRenderingContext2D;

    void handleResize(web.Event _) {
      if (isRunning) resize();
    }

    _onResize = handleResize.toJS;
    web.window.addEventListener('resize', _onResize!);
  }

  void detach() {
    final raf = _rafId;
    if (raf != null) web.window.cancelAnimationFrame(raf);
    _rafId = null;

    final resizeHandler = _onResize;
    if (resizeHandler != null) web.window.removeEventListener('resize', resizeHandler);
    _onResize = null;
  }

  void resize() {
    final canvas = _canvas;
    final context = _ctx;
    if (canvas == null || context == null) return;

    final dpr = web.window.devicePixelRatio;
    canvas
      ..width = (viewportWidth() * dpr).round()
      ..height = (viewportHeight() * dpr).round();
    context.setTransform(dpr.toJS, 0, 0, dpr, 0, 0);
  }

  void start() {
    _rafId ??= _requestNextFrame();
  }

  int _requestNextFrame() {
    return web.window.requestAnimationFrame(
      ((JSAny? _) {
        _rafId = null;
        if (frame(viewportWidth(), viewportHeight())) {
          _rafId = _requestNextFrame();
        }
      }).toJS,
    );
  }
}

class _ConfettiPiece {
  _ConfettiPiece({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.width,
    required this.height,
    required this.rotation,
    required this.rotationSpeed,
    required this.flipPhase,
    required this.color,
  });

  double x;
  double y;
  double vx;
  double vy;
  double width;
  double height;
  double rotation;
  double rotationSpeed;
  double flipPhase;
  final String color;
}

class ConfettiLayer extends CanvasLayer {
  ConfettiLayer() : super('confetti');

  static const _gravity = 0.35;
  static const _drag = 0.985;
  static const _flipSpeed = 0.18;
  static const _despawnMargin = 30.0;

  List<_ConfettiPiece> _pieces = [];
  Timer? _secondWaveTimer;

  @override
  void detach() {
    _secondWaveTimer?.cancel();
    _secondWaveTimer = null;
    super.detach();
  }

  void fire() {
    if (!ensureAttached() || prefersReducedMotion()) return;

    resize();
    final vp = viewport;
    final cannonCount = vp.isCompact ? 40 : 70;

    void fireSideCannons() {
      _spawnBurst(
        x: 0,
        y: vp.height,
        count: cannonCount,
        minAngleDeg: -80,
        maxAngleDeg: -45,
        minSpeed: 15 * vp.scale,
        maxSpeed: 25 * vp.scale,
      );
      _spawnBurst(
        x: vp.width,
        y: vp.height,
        count: cannonCount,
        minAngleDeg: -135,
        maxAngleDeg: -100,
        minSpeed: 15 * vp.scale,
        maxSpeed: 25 * vp.scale,
      );
    }

    fireSideCannons();
    _spawnBurst(
      x: vp.width / 2,
      y: vp.height / 2,
      count: vp.isCompact ? 60 : 90,
      minAngleDeg: -180,
      maxAngleDeg: 180,
      minSpeed: 4 * vp.scale,
      maxSpeed: 13 * vp.scale,
    );

    _secondWaveTimer?.cancel();
    _secondWaveTimer = Timer(const Duration(milliseconds: 250), fireSideCannons);

    start();
  }

  void _spawnBurst({
    required double x,
    required double y,
    required int count,
    required double minAngleDeg,
    required double maxAngleDeg,
    required double minSpeed,
    required double maxSpeed,
  }) {
    for (var i = 0; i < count; i++) {
      final angle = (minAngleDeg + rng.nextDouble() * (maxAngleDeg - minAngleDeg)) * pi / 180;
      final speed = minSpeed + rng.nextDouble() * (maxSpeed - minSpeed);
      _pieces.add(
        _ConfettiPiece(
          x: x,
          y: y,
          vx: cos(angle) * speed,
          vy: sin(angle) * speed,
          width: 6 + rng.nextDouble() * 6,
          height: 4 + rng.nextDouble() * 5,
          rotation: rng.nextDouble() * pi * 2,
          rotationSpeed: (rng.nextDouble() - 0.5) * 0.3,
          flipPhase: rng.nextDouble() * pi * 2,
          color: confettiColors[rng.nextInt(confettiColors.length)],
        ),
      );
    }
  }

  @override
  bool frame(double width, double height) {
    ctx.clearRect(0, 0, width, height);

    final alive = <_ConfettiPiece>[];
    for (final p in _pieces) {
      p.vy = (p.vy + _gravity) * _drag;
      p.vx *= _drag;
      p.x += p.vx;
      p.y += p.vy;
      p.rotation += p.rotationSpeed;
      p.flipPhase += _flipSpeed;

      if (p.y >= height + _despawnMargin) continue;

      alive.add(p);
      ctx
        ..save()
        ..translate(p.x, p.y)
        ..rotate(p.rotation)
        ..scale(1, cos(p.flipPhase))
        ..fillStyle = p.color.toJS
        ..fillRect(-p.width / 2, -p.height / 2, p.width, p.height)
        ..restore();
    }

    _pieces = alive;
    return _pieces.isNotEmpty;
  }
}

class _SobParticle {
  _SobParticle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.size,
    required this.rotationSpeed,
    required this.delayFrames,
  });

  double x;
  double y;
  double vx;
  double vy;
  double size;
  double rotationSpeed;
  double rotation = 0;
  int delayFrames;
  int age = 0;
}

class SobLayer extends CanvasLayer {
  SobLayer() : super('sobCanvas');

  static const _emoji = '😭';
  static const _fontFamily = '"Apple Color Emoji","Segoe UI Emoji","Noto Color Emoji",sans-serif';
  static const _lifeFrames = 300;
  static const _fadeFrames = 60;
  static const _gravity = 0.55;
  static const _bounceRestitution = 0.62;
  static const _minBounceVelocity = 2.5;

  List<_SobParticle> _particles = [];

  void burst() {
    if (!ensureAttached()) return;
    resize();

    final vp = viewport;
    final count = vp.isCompact ? 16 : 28;
    final minSize = vp.isCompact ? 30.0 : 36.0;
    final sizeRange = vp.isCompact ? 30.0 : 44.0;

    for (var i = 0; i < count; i++) {
      final size = minSize + rng.nextDouble() * sizeRange;
      _particles.add(
        _SobParticle(
          x: size + rng.nextDouble() * (vp.width - size * 2),
          y: vp.height - size / 2,
          vx: (rng.nextDouble() - 0.5) * 8,
          vy: -(14 + rng.nextDouble() * 12) * vp.scale,
          size: size,
          rotationSpeed: (rng.nextDouble() - 0.5) * 0.25,
          delayFrames: rng.nextInt(30),
        ),
      );
    }
    start();
  }

  @override
  bool frame(double width, double height) {
    ctx
      ..clearRect(0, 0, width, height)
      ..textAlign = 'center'
      ..textBaseline = 'middle';

    final alive = <_SobParticle>[];
    for (final p in _particles) {
      if (p.delayFrames > 0) {
        p.delayFrames--;
        alive.add(p);
        continue;
      }

      _stepParticle(p, width, height);

      final opacity = p.age > _lifeFrames ? 1 - (p.age - _lifeFrames) / _fadeFrames : 1.0;
      if (opacity <= 0) continue;

      alive.add(p);
      _drawParticle(p, opacity);
    }

    _particles = alive;
    if (_particles.isEmpty) ctx.clearRect(0, 0, width, height);
    return _particles.isNotEmpty;
  }

  void _stepParticle(_SobParticle p, double width, double height) {
    p.age++;
    p.vy += _gravity;
    p.x += p.vx;
    p.y += p.vy;
    p.rotation += p.rotationSpeed;

    final radius = p.size / 2;
    final floorY = height - radius;

    if (p.y > floorY) {
      p.y = floorY;
      if (p.vy.abs() > _minBounceVelocity) {
        p.vy *= -_bounceRestitution;
        p.vx *= 0.92;
        p.rotationSpeed *= 0.8;
      } else {
        p.vy = 0;
        p.vx *= 0.9;
        p.rotationSpeed *= 0.9;
      }
    }

    if (p.x < radius) {
      p.x = radius;
      p.vx = p.vx.abs();
    } else if (p.x > width - radius) {
      p.x = width - radius;
      p.vx = -p.vx.abs();
    }
  }

  void _drawParticle(_SobParticle p, double opacity) {
    final popScale = min(1.0, p.age / 8);
    ctx
      ..save()
      ..globalAlpha = opacity
      ..translate(p.x, p.y)
      ..rotate(p.rotation)
      ..scale(popScale, popScale)
      ..font = '${p.size}px $_fontFamily'
      ..fillText(_emoji, 0, 0)
      ..restore();
  }
}
