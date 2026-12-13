import 'package:jaspr/dom.dart';

class ConfettiStyles {
  @css
  static List<StyleRule> get styles => [
    css('#confetti, .sob-canvas').styles(
      raw: {
        'position': 'fixed',
        'inset': '0',
        'width': '100%',
        'height': '100%',
        'pointer-events': 'none',
        'z-index': '1100',
      },
    ),

    css('.heartbreak', [
      css('&').styles(
        display: .flex,
        alignItems: .center,
        justifyContent: .center,
        raw: {
          'position': 'fixed',
          'inset': '0',
          'pointer-events': 'none',
          'z-index': '1101',
        },
      ),
      css('&:not(.pop):not(.quake):not(.fall)').styles(display: .none),
      css('& svg').styles(
        raw: {
          'width': 'min(42vmin, 240px)',
          'height': 'auto',
          'overflow': 'visible',
          'filter': 'drop-shadow(0 0 24px rgba(255, 93, 143, 0.55))',
        },
      ),
      css('&.pop svg').styles(raw: {'animation': 'hb-pop 260ms ease-out'}),
      css('&.quake svg').styles(raw: {'animation': 'hb-quake 1100ms linear'}),
      css('&.quake .hb-crack').styles(
        raw: {
          'animation': 'hb-crack 990ms ease-in forwards',
        },
      ),
      css('&.fall .hb-crack').styles(display: .none),
      css('&.fall .hb-left').styles(raw: {'animation': 'hb-fall-left 1300ms forwards'}),
      css('&.fall .hb-right').styles(raw: {'animation': 'hb-fall-right 1300ms forwards'}),
    ]),

    css('.hb-half').styles(
      raw: {
        'transform-box': 'view-box',
        'transform-origin': '50px 88px',
      },
    ),
    css('.hb-crack').styles(
      raw: {
        'fill': 'none',
        'stroke': 'var(--bg-main)',
        'stroke-width': '1.8',
        'stroke-linejoin': 'miter',
        'stroke-dasharray': '1',
        'stroke-dashoffset': '1',
      },
    ),
  ];
}
