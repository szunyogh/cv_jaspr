import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class GameFrame extends StatelessComponent {
  const GameFrame({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'game', classes: 'game-section', [
      h2(classes: 'game-title', [.text('// game.dart')]),
      iframe(
        src: 'game/play.html',
        classes: 'game-frame',
        attributes: const {
          'title': 'Játék',
          'loading': 'lazy',
          'allow': 'fullscreen',
        },
        [],
      ),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.game-section').styles(
      raw: {
        'margin': '40px 0 0',
        'scroll-margin-top': '72px',
      },
    ),

    css('.game-title').styles(
      raw: {
        'color': 'var(--syn-comment)',
        'font-style': 'italic',
        'font-size': '14px',
        'font-weight': 'normal',
        'margin': '0 0 12px 0',
      },
    ),

    css('.game-frame').styles(
      raw: {
        'display': 'block',
        'width': '100%',
        'height': '70vh',
        'min-height': '420px',
        'border': '1px solid var(--guide-color)',
        'border-radius': '6px',
        'background': 'var(--bg-sidebar)',
      },
    ),

    css.media(MediaQuery.screen(maxWidth: 700.px), [
      css('.game-frame').styles(raw: {'height': '60vh', 'min-height': '360px'}),
    ]),
  ];
}
