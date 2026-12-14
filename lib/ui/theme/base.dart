import 'package:jaspr/dom.dart';

class BaseStyles {
  @css
  static List<StyleRule> get styles => [
    css('html').styles(
      raw: {
        '-webkit-text-size-adjust': '100%',
        'scroll-behavior': 'smooth',
      },
    ),
    css('body').styles(
      raw: {
        'margin': '0',
        'padding': '0',
        'background-color': 'var(--bg-main)',
        'font-family': "'Consolas', 'Courier New', Courier, monospace",
        'color': 'var(--text)',
        'display': 'block',
      },
    ),
    css('a', [
      css('&').styles(raw: {'color': 'inherit', 'text-decoration': 'none'}),
      css('&:hover').styles(
        raw: {
          'text-decoration': 'underline',
          'text-underline-offset': '3px',
        },
      ),
    ]),
  ];
}
