// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:cv_jaspr/ui/page/home.dart' as _home;
import 'package:cv_jaspr/ui/widget/indicator.dart' as _indicator;

/// Default [ServerOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.server.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultServerOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ServerOptions get defaultServerOptions => ServerOptions(
  clientId: 'main.client.dart.js',
  clients: {
    _home.HomePage: ClientTarget<_home.HomePage>('home'),
    _indicator.IndicatorWidget: ClientTarget<_indicator.IndicatorWidget>(
      'indicator',
    ),
  },
);
