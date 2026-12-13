import 'package:jaspr/dom.dart';

class GameLinkStyles {
  @css
  static List<StyleRule> get styles => [
    css('.game-link', [
      css('&').styles(
        display: .block,
        raw: {
          'box-sizing': 'border-box',
          'max-width': '100%',
          'margin': '0 0 20px',
          'padding': '10px 14px',
          'font': '14px/1.4 Consolas, Menlo, "Courier New", monospace',
          'color': '#cdd6f4',
          'background': '#181825',
          'border': '1px solid #45475a',
          'border-left': '4px solid #a6e3a1',
          'border-radius': '6px',
          'text-decoration': 'none',
          'transition': 'border-color .2s, background .2s',
        },
      ),
      css('small').styles(
        display: .block,
        raw: {
          'color': '#6c7086',
          'font-size': '12px',
        },
      ),
      css('&:hover').styles(raw: {'background': '#1e1e2e', 'border-color': '#a6e3a1'}),
      css('&:focus-visible').styles(raw: {'background': '#1e1e2e', 'border-color': '#a6e3a1'}),
    ]),
  ];
}
