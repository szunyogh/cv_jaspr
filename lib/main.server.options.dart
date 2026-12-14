// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:cv_jaspr/ui/page/home.dart' as _home;
import 'package:cv_jaspr/ui/theme/base.dart' as _base;
import 'package:cv_jaspr/ui/theme/code.dart' as _code;
import 'package:cv_jaspr/ui/theme/confetti.dart' as _confetti;
import 'package:cv_jaspr/ui/theme/dialog.dart' as _dialog;
import 'package:cv_jaspr/ui/theme/game_link.dart' as _game_link;
import 'package:cv_jaspr/ui/theme/layout.dart' as _layout;
import 'package:cv_jaspr/ui/theme/profile.dart' as _profile;
import 'package:cv_jaspr/ui/theme/variables.dart' as _variables;
import 'package:cv_jaspr/ui/widget/game_frame.dart' as _game_frame;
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
  styles: () => [
    ..._base.BaseStyles.styles,
    ..._code.CodeStyles.styles,
    ..._confetti.ConfettiStyles.styles,
    ..._dialog.DialogStyles.styles,
    ..._game_link.GameLinkStyles.styles,
    ..._layout.LayoutStyles.styles,
    ..._profile.ProfileStyles.styles,
    ..._variables.ThemeVariables.styles,
    ..._game_frame.GameFrame.styles,
  ],
);
