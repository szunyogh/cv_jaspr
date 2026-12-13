import 'dart:async';

import 'package:cv_jaspr/core/browser.dart';
import 'package:cv_jaspr/logic/base.dart';
import 'package:cv_jaspr/logic/home/home_state.dart';
import 'package:cv_jaspr/logic/indicator/indicator_logic.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import 'package:universal_web/js_interop.dart';
import 'package:universal_web/web.dart' as web;

const _margin = 40.0;

final homeLogic = NotifierProvider<HomeLogic, HomeState>(HomeLogic.new);

class HomeLogic extends BaseLogic<HomeState> {
  void Function()? _cleanupScrollWatch;

  @override
  HomeState build() {
    ref.onDispose(() {
      _cleanupScrollWatch?.call();
      _cleanupScrollWatch = null;
    });
    return const HomeState();
  }

  void openDrawer() {
    if (state.isDrawerOpen) return;
    changeState((current) => current.copyWith(isDrawerOpen: true));
  }

  void closeDrawer() {
    if (!state.isDrawerOpen) return;
    changeState((current) => current.copyWith(isDrawerOpen: false));
  }

  void setDrawerOpen(bool isOpen) {
    if (state.isDrawerOpen == isOpen) return;
    changeState((current) => current.copyWith(isDrawerOpen: isOpen));
  }

  void watchBottom({void Function()? onReached}) {
    if (!kIsWeb) return;

    _cleanupScrollWatch?.call();
    _cleanupScrollWatch = _onceAtBottom(() {
      changeState((current) => current.copyWith(isBottomReached: true));

      ref.read(indicatorLogic.notifier).openHiringDialog();

      onReached?.call();
    });
  }

  void Function()? _onceAtBottom(void Function() callback) {
    final sentinel = web.document.getElementById('pageEnd');
    if (sentinel == null) return null;

    final vv = web.window.visualViewport;
    final subs = <(web.EventTarget, String)>[
      (web.window, 'scroll'),
      (web.window, 'scrollend'),
      (web.window, 'resize'),
      (web.window, 'touchend'),
      if (vv != null) ...[(vv, 'resize'), (vv, 'scroll')],
    ];

    var fired = false;
    Timer? poll;
    late final JSFunction handler;

    void cleanup() {
      poll?.cancel();
      for (final (target, type) in subs) {
        target.removeEventListener(type, handler);
      }
    }

    void check() {
      if (fired || web.window.scrollY <= 0) return;
      final vh = vv?.height ?? viewportHeight();
      if (sentinel.getBoundingClientRect().top <= vh + _margin) {
        fired = true;
        cleanup();
        callback();
      }
    }

    void onEvent(web.Event _) => check();
    handler = onEvent.toJS;

    for (final (target, type) in subs) {
      target.addEventListener(type, handler);
    }
    poll = Timer.periodic(const Duration(milliseconds: 300), (_) => check());

    return cleanup;
  }
}
