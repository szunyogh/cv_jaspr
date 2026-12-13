import 'package:cv_jaspr/app.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';

import 'main.server.options.dart';

// ignore: unused_import
import 'package:cv_jaspr/ui/theme/theme.dart';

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
        link(rel: 'stylesheet', href: 'styles/animations.css'),
      ],
      body: const ProviderScope(child: App()),
    ),
  );
}
