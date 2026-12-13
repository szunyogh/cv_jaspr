import 'package:cv_jaspr/core/main_source.dart';
import 'package:cv_jaspr/ui/widget/code_block.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class MainContentWidget extends StatelessComponent {
  const MainContentWidget({super.key});

  @override
  Component build(BuildContext context) {
    return div([
      a(
        classes: 'game-link',
        href: 'game/',
        attributes: const {'target': '_blank', 'rel': 'noopener'},
        [
          .text('🎮 Unatkozol a munkában? Tessék, egy játék.'),
          small([.text('// game.dart: bugok, spagettikód és egy szunyog')]),
        ],
      ),
      const CodeBlock(mainSource),
      div(
        id: 'pageEnd',
        attributes: const {'aria-hidden': 'true', 'style': 'height:1px'},
        [],
      ),
    ]);
  }
}
