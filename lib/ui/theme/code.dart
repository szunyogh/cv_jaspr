import 'package:jaspr/dom.dart';

class CodeStyles {
  static const _tokens = {
    'kw': '--syn-keyword',
    'typ': '--syn-type',
    'str': '--syn-string',
    'mth': '--syn-method',
    'var': '--syn-variable',
    'num': '--syn-number',
    'pnc': '--syn-punctuation',
  };

  @css
  static List<StyleRule> get styles => [
    css('pre').styles(
      raw: {
        'margin': '0',
        'white-space': 'pre-wrap',
        'overflow-wrap': 'anywhere',
        'font-size': '14px',
        'line-height': '1.6',
        'tab-size': '2',
      },
    ),

    for (final t in _tokens.entries) css('.${t.key}').styles(raw: {'color': 'var(${t.value})'}),

    css('.com').styles(
      raw: {
        'color': 'var(--syn-comment)',
        'font-style': 'italic',
      },
    ),

    css.media(MediaQuery.screen(maxWidth: 1100.px), [
      css('.sidebar pre').styles(raw: {'font-size': '13px'}),
    ]),
    css.media(MediaQuery.screen(maxWidth: 700.px), [
      css('pre').styles(raw: {'font-size': '12.5px', 'line-height': '1.55'}),
    ]),
  ];
}
