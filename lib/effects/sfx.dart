import 'dart:math';
import 'dart:typed_data';

import 'package:universal_web/js_interop.dart';
import 'package:universal_web/web.dart' as web;

class Sfx {
  static const _minGain = 0.0001;
  static const _attackTime = 0.02;
  static const _stopBuffer = 0.05;
  static const _unlockEvents = ['pointerup', 'touchend', 'click', 'keydown'];

  web.AudioContext? _ctx;
  bool muted = false;

  final _rng = Random();
  final _unlockers = <(String, JSFunction)>[];

  web.AudioContext? _ensureContext() {
    try {
      return _ctx ??= web.AudioContext();
    } catch (_) {
      return null;
    }
  }

  void listenForUnlock() {
    void unlock(web.Event _) {
      final ctx = _ensureContext();
      if (ctx == null || ctx.state == 'running') return;

      ctx.resume().toDart.then((_) {}, onError: (_) {});

      try {
        final src = ctx.createBufferSource()
          ..buffer = ctx.createBuffer(1, 1, 22050)
          ..connect(ctx.destination);
        src.start(0);
      } catch (_) {}
    }

    final handler = unlock.toJS;
    for (final type in _unlockEvents) {
      web.window.addEventListener(type, handler);
      _unlockers.add((type, handler));
    }
  }

  void dispose() {
    for (final (type, handler) in _unlockers) {
      web.window.removeEventListener(type, handler);
    }
    _unlockers.clear();
    _ctx?.close();
    _ctx = null;
  }

  void _whenRunning(web.AudioContext ctx, void Function() play) {
    if (ctx.state == 'running') {
      play();
      return;
    }
    ctx.resume().toDart.then((_) {
      if (ctx.state == 'running') play();
    }, onError: (_) {});
  }

  void _tone(
    double freq, {
    double start = 0,
    required double dur,
    String type = 'sine',
    double vol = 0.2,
    double? slideTo,
  }) {
    final ctx = _ensureContext();
    if (ctx == null || muted) return;

    _whenRunning(ctx, () {
      final t = ctx.currentTime + start;
      final osc = ctx.createOscillator()..type = type;
      osc.frequency.setValueAtTime(freq, t);
      if (slideTo != null) {
        osc.frequency.exponentialRampToValueAtTime(slideTo, t + dur);
      }

      final gain = ctx.createGain();
      gain.gain
        ..setValueAtTime(_minGain, t)
        ..exponentialRampToValueAtTime(vol, t + _attackTime)
        ..exponentialRampToValueAtTime(_minGain, t + dur);

      osc
        ..connect(gain)
        ..start(t)
        ..stop(t + dur + _stopBuffer);
      gain.connect(ctx.destination);
    });
  }

  void _noise({
    double start = 0,
    required double dur,
    required double vol,
    required String filterType,
    required double freq,
  }) {
    final ctx = _ensureContext();
    if (ctx == null || muted) return;

    _whenRunning(ctx, () {
      final t = ctx.currentTime + start;
      final length = max(1, (ctx.sampleRate * dur).floor());
      final samples = Float32List(length);
      for (var i = 0; i < length; i++) {
        samples[i] = _rng.nextDouble() * 2 - 1;
      }

      final buffer = ctx.createBuffer(1, length, ctx.sampleRate)..copyToChannel(samples.toJS, 0);

      final src = ctx.createBufferSource()..buffer = buffer;
      final filter = ctx.createBiquadFilter()
        ..type = filterType
        ..frequency.value = freq;

      final gain = ctx.createGain();
      gain.gain
        ..setValueAtTime(vol, t)
        ..exponentialRampToValueAtTime(_minGain, t + dur);

      src.connect(filter);
      filter.connect(gain);
      gain.connect(ctx.destination);
      src.start(t);
    });
  }

  void _wail(double freq, {required double start, required double dur, required double slideTo}) {
    _tone(freq, start: start, dur: dur, type: 'triangle', vol: 0.14, slideTo: slideTo);
    _tone(freq, start: start, dur: dur, type: 'sawtooth', vol: 0.03, slideTo: slideTo);
  }

  void _sob(double freq, {required double start, required double dur, required double slideTo}) {
    _tone(freq, start: start, dur: dur, type: 'square', vol: 0.05, slideTo: slideTo);
  }

  void pop() => _tone(380, dur: 0.14, type: 'sine', vol: 0.2, slideTo: 900);

  void nope() {
    _tone(300, dur: 0.14, type: 'square', vol: 0.07, slideTo: 210);
    _tone(210, start: 0.13, dur: 0.2, type: 'square', vol: 0.07, slideTo: 140);
  }

  void yes() {
    _tone(523, dur: 0.18, type: 'triangle', vol: 0.2);
    _tone(659, start: 0.1, dur: 0.18, type: 'triangle', vol: 0.2);
    _tone(784, start: 0.2, dur: 0.18, type: 'triangle', vol: 0.2);
    _tone(1047, start: 0.3, dur: 0.7, type: 'triangle', vol: 0.22);
    _tone(1319, start: 0.3, dur: 0.7, type: 'sine', vol: 0.08);
  }

  void sad() {
    _tone(392, dur: 0.3, type: 'sawtooth', vol: 0.07);
    _tone(370, start: 0.32, dur: 0.3, type: 'sawtooth', vol: 0.07);
    _tone(349, start: 0.64, dur: 0.3, type: 'sawtooth', vol: 0.07);
    _tone(330, start: 0.96, dur: 1.0, type: 'sawtooth', vol: 0.07, slideTo: 262);
  }

  void quake() {
    _tone(48, dur: 1.1, type: 'sawtooth', vol: 0.12, slideTo: 36);
    _noise(start: 0.0, dur: 0.35, vol: 0.18, filterType: 'lowpass', freq: 150);
    _noise(start: 0.35, dur: 0.4, vol: 0.3, filterType: 'lowpass', freq: 180);
    _noise(start: 0.75, dur: 0.4, vol: 0.45, filterType: 'lowpass', freq: 220);
  }

  void crack() {
    _noise(dur: 0.12, vol: 0.6, filterType: 'highpass', freq: 1800);
    _noise(start: 0.02, dur: 0.4, vol: 0.35, filterType: 'bandpass', freq: 900);
    _noise(start: 0.16, dur: 0.08, vol: 0.3, filterType: 'highpass', freq: 2500);
    _tone(180, dur: 0.4, type: 'square', vol: 0.12, slideTo: 40);
  }

  void cry() {
    _wail(640, start: 0, dur: 0.5, slideTo: 430);
    _wail(600, start: 0.55, dur: 0.5, slideTo: 390);
    _wail(560, start: 1.1, dur: 0.7, slideTo: 320);
    _sob(320, start: 1.9, dur: 0.08, slideTo: 260);
    _sob(320, start: 2.05, dur: 0.08, slideTo: 260);
    _sob(300, start: 2.25, dur: 0.08, slideTo: 250);
    _sob(280, start: 2.5, dur: 0.12, slideTo: 220);
  }
}
