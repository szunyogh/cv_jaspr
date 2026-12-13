import 'package:jaspr/dom.dart';

class ProfileStyles {
  @css
  static List<StyleRule> get styles => [
    css('.profile-wrapper').styles(raw: {'margin-bottom': '20px'}),

    css('.profile-img').styles(
      raw: {
        'width': '100%',
        'max-width': '280px',
        'aspect-ratio': '1 / 1',
        'object-fit': 'cover',
        'object-position': 'center 20%',
        'border': '3px solid var(--img-border)',
        'box-sizing': 'border-box',
        'display': 'block',
      },
    ),

    css('.name-title', [
      css('&').styles(raw: {'margin-bottom': '40px'}),
      css('h1').styles(
        raw: {
          'color': 'var(--text-strong)',
          'font-size': '32px',
          'margin': '0 0 10px 0',
          'font-weight': 'bold',
        },
      ),
      css('h2').styles(
        raw: {
          'color': 'var(--accent-cyan)',
          'font-size': '16px',
          'margin': '0 0 10px 0',
          'font-weight': 'bold',
        },
      ),
      css('p').styles(
        raw: {
          'color': 'var(--text-dim)',
          'font-size': '16px',
          'margin': '0',
        },
      ),
    ]),

    css.media(MediaQuery.screen(maxWidth: 1100.px), [
      css('.profile-img').styles(raw: {'max-width': '220px'}),
      css('.name-title', [
        css('&').styles(raw: {'margin-bottom': '28px'}),
        css('h1').styles(raw: {'font-size': '26px'}),
        css('h2, p').styles(raw: {'font-size': '15px'}),
      ]),
    ]),
  ];
}
