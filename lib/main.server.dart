import 'package:cv_jaspr/app.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';

import 'main.server.options.dart';

const _stylesheets = [
  'css/variables.css',
  'css/base.css',
  'css/layout.css',
  'css/profile.css',
  'css/code.css',
  'css/drawer.css',
  'css/dialog.css',
  'css/confetti.css',
  'css/game-link.css',
];

void main() {
  Jaspr.initializeApp(
    options: defaultServerOptions,
  );

  runApp(
    Document(
      title: 'Szunyogh Tamás - CV',
      base: '/cv_jaspr/',
      meta: const {'theme-color': '#1e1e2e'},
      head: [
        link(
          rel: 'icon',
          href: 'favicon.svg',
          attributes: const {'type': 'image/svg+xml'},
        ),
        for (final css in _stylesheets) link(rel: 'stylesheet', href: css),
      ],
      body: const ProviderScope(child: App()),
    ),
  );
}
