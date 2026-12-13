// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/client.dart';

import 'package:cv_jaspr/ui/page/home.dart' deferred as _home;
import 'package:cv_jaspr/ui/widget/indicator.dart' deferred as _indicator;

/// Default [ClientOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.client.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultClientOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ClientOptions get defaultClientOptions => ClientOptions(
  clients: {
    'home': ClientLoader((p) => _home.HomePage(), loader: _home.loadLibrary),
    'indicator': ClientLoader(
      (p) => _indicator.IndicatorWidget(),
      loader: _indicator.loadLibrary,
    ),
  },
);
