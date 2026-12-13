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
}
