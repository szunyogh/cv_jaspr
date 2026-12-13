import 'package:cv_jaspr/ui/page/home.dart';
import 'package:cv_jaspr/ui/widget/indicator.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class App extends StatefulComponent {
  const App({super.key});

  @override
  State<App> createState() => AppState();
}

class AppState extends State<App> {
  @override
  Component build(BuildContext context) {
    return div([
      const HomePage(),
      const IndicatorWidget(),
    ]);
  }

  //@css
  //static List<StyleRule> get styles => [
  //  css('.main', [
  //    // The '&' refers to the parent selector of a nested style rules.
  //    css('&').styles(
  //      display: .flex,
  //      height: 100.vh,
  //      flexDirection: .row,
  //      flexWrap: .wrap,
  //    ),
  //    css('section').styles(
  //      display: .flex,
  //      flexDirection: .column,
  //      justifyContent: .center,
  //      alignItems: .center,
  //      flex: Flex(grow: 1, shrink: 0, basis: 400.px),
  //    ),
  //  ]),
  //];
}
