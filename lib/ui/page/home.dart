import 'package:cv_jaspr/logic/home/home_logic.dart';
import 'package:cv_jaspr/ui/widget/game_frame.dart';
import 'package:cv_jaspr/ui/widget/main_content.dart';
import 'package:cv_jaspr/ui/widget/sidebar.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';

@client
class HomePage extends StatefulComponent {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    if (!kIsWeb) return;

    context.read(homeLogic.notifier).watchBottom();
  }

  @override
  Component build(BuildContext context) {
    final logic = context.watch(homeLogic.notifier);
    final isOpen = context.watch(homeLogic.select((state) => state.isDrawerOpen));

    return div([
      header(classes: 'mobile-bar', [
        button(
          id: 'drawerToggle',
          classes: 'mb-btn',
          attributes: {
            'type': 'button',
            'aria-label': 'Profil megnyitása',
            'aria-controls': 'drawer',
            'aria-expanded': '$isOpen',
          },
          onClick: () => logic.openDrawer(),
          [.text('☰')],
        ),
        div(classes: 'mb-text', [
          span(classes: 'mb-name', [.text('Szunyogh Tamás')]),
          span(classes: 'mb-role', [.text('Flutter / Mobilalkalmazás-fejlesztő')]),
        ]),
      ]),
      div(
        id: 'drawerScrim',
        classes: isOpen ? 'drawer-scrim open' : 'drawer-scrim',
        events: {'click': (_) => logic.closeDrawer()},
        [],
      ),
      div(classes: 'page-container', [
        div(id: 'drawer', classes: isOpen ? 'sidebar open' : 'sidebar', [
          div(classes: 'drawer-head', [
            span([.text('// profile.dart')]),
            button(
              id: 'drawerClose',
              classes: 'drawer-close',
              attributes: const {'type': 'button', 'aria-label': 'Bezárás'},
              onClick: () => logic.closeDrawer(),
              [.text('✕')],
            ),
          ]),
          const SidebarWidget(),
        ]),
        div(classes: 'main-content', [
          const MainContentWidget(),
          const GameFrame(),
        ]),
      ]),
    ]);
  }
}
