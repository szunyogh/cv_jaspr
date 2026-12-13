import 'dart:async';
import 'package:cv_jaspr/logic/indicator/indicator_logic.dart';
import 'package:cv_jaspr/ui/widget/hiring_dialog.dart';
import 'package:cv_jaspr/ui/widget/intro_dialog.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';
import 'package:universal_web/web.dart' as web;

@client
class IndicatorWidget extends StatefulComponent {
  const IndicatorWidget({super.key});

  @override
  State<IndicatorWidget> createState() => _IndicatorWidgetState();
}

class _IndicatorWidgetState extends State<IndicatorWidget> {
  StreamSubscription<web.KeyboardEvent>? _keySub;

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) return;

    final logic = context.read(indicatorLogic.notifier);

    context.binding.addPostFrameCallback(() => logic.open());

    _keySub = web.EventStreamProviders.keyDownEvent.forTarget(web.document).listen((e) {
      if (e.key == 'Escape') logic.handleEscape();
    });
  }

  @override
  void dispose() {
    _keySub?.cancel();
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    return Component.fragment([
      div(
        classes: 'cv-overlays',
        [
          const HiringDialog(),
          const IntroDialog(),
        ],
      ),
      Component.element(
        tag: 'canvas',
        id: 'confetti',
        attributes: const {'aria-hidden': 'true'},
      ),
      Component.element(
        tag: 'canvas',
        id: 'sobCanvas',
        classes: 'sob-canvas',
        attributes: const {'aria-hidden': 'true'},
      ),
      div(
        id: 'heartbreak',
        classes: 'heartbreak',
        attributes: const {'aria-hidden': 'true'},
        [RawText(_heartSvg)],
      ),
    ]);
  }
}

const _heartSvg = r'''
<svg viewBox="0 0 100 90" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="hbGrad" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0" stop-color="#ff5d8f"/>
      <stop offset="1" stop-color="#d81b54"/>
    </linearGradient>
    <clipPath id="hbLeft">
      <polygon points="-10,-10 50,-10 50,0 45,12 55,24 44,38 56,52 46,66 53,78 50,90 50,100 -10,100"/>
    </clipPath>
    <clipPath id="hbRight">
      <polygon points="110,-10 50,-10 50,0 45,12 55,24 44,38 56,52 46,66 53,78 50,90 50,100 110,100"/>
    </clipPath>
    <path id="hbShape" d="M50 88 C20 62 2 44 2 26 C2 12 13 2 27 2 C37 2 46 8 50 16 C54 8 63 2 73 2 C87 2 98 12 98 26 C98 44 80 62 50 88 Z"/>
  </defs>
  <g class="hb-half hb-left" clip-path="url(#hbLeft)">
    <use href="#hbShape" fill="url(#hbGrad)"/>
  </g>
  <g class="hb-half hb-right" clip-path="url(#hbRight)">
    <use href="#hbShape" fill="url(#hbGrad)"/>
  </g>
  <polyline class="hb-crack" points="50,0 45,12 55,24 44,38 56,52 46,66 53,78 50,90" pathLength="1"/>
</svg>
''';
