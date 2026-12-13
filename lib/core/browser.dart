import 'dart:async';

import 'package:cv_jaspr/core/config.dart';
import 'package:universal_web/web.dart' as web;

// Minden függvény csak böngészőben hívható (kIsWeb ellenőrzés a hívónál).

/// A láthatóvá váló terület mérete (a görgetősáv nélkül), ami a
/// `position: fixed; inset: 0` elemek tényleges mérete is.
double viewportWidth() => web.document.documentElement!.clientWidth.toDouble();
double viewportHeight() => web.document.documentElement!.clientHeight.toDouble();

bool prefersReducedMotion() => web.window.matchMedia('(prefers-reduced-motion: reduce)').matches;

void openMailClient() {
  web.window.location.href = 'mailto:$contactEmail?subject=${Uri.encodeComponent(mailSubject)}';
}

/// Típusos eseményfolyam bármely célponton (window, document, ...).
Stream<T> onEvent<T extends web.Event>(
  web.EventTarget target,
  String type, {
  bool capture = false,
}) => web.EventStreamProvider<T>(type).forTarget(target, useCapture: capture);
