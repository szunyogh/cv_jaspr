import 'package:cv_jaspr/core/sidebar_source.dart';
import 'package:cv_jaspr/ui/widget/code_block.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class SidebarWidget extends StatelessComponent {
  const SidebarWidget({super.key});

  @override
  Component build(BuildContext context) {
    return div([
      div(classes: 'profile-wrapper', [
        img(src: 'profile.jpg', alt: 'Profile', classes: 'profile-img'),
      ]),
      div(classes: 'name-title', [
        h1([.text('Szunyogh Tamás')]),
        h2([.text('Flutter / Mobilalkalmazás-fejlesztő')]),
        p([.text('Budapest')]),
      ]),
      const CodeBlock(sidebarSource),
    ]);
  }
}
