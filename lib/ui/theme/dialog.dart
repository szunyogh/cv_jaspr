import 'package:jaspr/dom.dart';

class DialogStyles {
  @css
  static List<StyleRule> get styles => [
    css('.dlg-overlay', [
      css('&').styles(
        display: .none,
        alignItems: .center,
        justifyContent: .center,
        raw: {
          'position': 'fixed',
          'inset': '0',
          'z-index': '1000',
          'padding': '16px',
          'box-sizing': 'border-box',
          'background': 'rgba(0, 0, 0, 0.65)',
        },
      ),
      css('&.open').styles(display: .flex),
    ]),

    css('body:has(.dlg-overlay.open)').styles(raw: {'overflow': 'hidden'}),

    css('.dlg', [
      css('&').styles(
        raw: {
          'width': 'max-content',
          'min-width': '360px',
          'max-width': 'min(640px, 100%)',
          'background': 'var(--bg-dialog)',
          'border': '1px solid var(--guide-color)',
          'border-radius': '8px',
          'box-shadow': '0 20px 60px rgba(0, 0, 0, 0.6)',
          'overflow': 'hidden',
          'animation': 'dlg-pop 0.25s ease-out',
          'transition': 'transform 0.28s cubic-bezier(0.2, 0.8, 0.2, 1)',
        },
      ),
      css('&.dlg-wide').styles(raw: {'max-width': 'min(820px, 100%)'}),
    ]),

    css('.dlg-bar').styles(
      display: .flex,
      alignItems: .center,
      justifyContent: .spaceBetween,
      raw: {
        'padding': '8px 14px',
        'background': 'var(--bg-sidebar)',
        'color': 'var(--text-dim)',
        'font-size': '12px',
      },
    ),

    css('.dlg-mute').styles(
      raw: {
        'background': 'none',
        'border': '0',
        'color': 'inherit',
        'cursor': 'pointer',
        'font-size': '14px',
        'padding': '2px 4px',
        'margin-left': '8px',
      },
    ),

    css('.dlg-body').styles(raw: {'padding': '24px 22px 8px'}),

    css('.dlg-title').styles(
      raw: {
        'color': 'var(--text-strong)',
        'font-size': '20px',
        'font-weight': 'bold',
        'margin': '0 0 12px 0',
      },
    ),

    css('.dlg-text', [
      css('&').styles(
        raw: {
          'color': 'var(--text)',
          'font-size': '15px',
          'line-height': '1.6',
          'margin': '0',
        },
      ),
      css('& + &').styles(raw: {'margin-top': '10px'}),
    ]),

    css('.dlg-actions').styles(
      display: .flex,
      raw: {'gap': '10px', 'padding': '20px 22px 22px'},
    ),

    css('.dlg-btn', [
      css('&').styles(
        raw: {
          'flex': '1 1 0',
          'min-width': '0',
          'font-family': 'inherit',
          'font-size': '14px',
          'text-align': 'center',
          'padding': '9px 16px',
          'border-radius': '4px',
          'cursor': 'pointer',
          'border': '1px solid transparent',
        },
      ),
      css('&.yes').styles(
        raw: {
          'background': 'var(--accent-cyan)',
          'color': 'var(--bg-sidebar)',
          'font-weight': 'bold',
        },
      ),
      css('&.yes:hover').styles(raw: {'filter': 'brightness(1.15)'}),
      css('&.no').styles(
        raw: {
          'background': 'transparent',
          'color': 'var(--text)',
          'border-color': 'var(--guide-color)',
        },
      ),
      css('&.no:hover').styles(raw: {'background': 'var(--bg-hover)'}),
    ]),

    css('a.dlg-btn').styles(
      display: .flex,
      alignItems: .center,
      justifyContent: .center,
      raw: {'box-sizing': 'border-box', 'line-height': 'normal'},
    ),
    css('a.dlg-btn:hover').styles(raw: {'text-decoration': 'none'}),

    css.media(MediaQuery.screen(minWidth: 701.px), [
      css('.dlg-wide .dlg-btn').styles(
        raw: {
          'white-space': 'nowrap',
          'padding-left': '28px',
          'padding-right': '28px',
        },
      ),
    ]),

    css.media(MediaQuery.screen(maxWidth: 700.px), [
      css('.dlg-body').styles(raw: {'padding': '20px 18px 4px'}),
      css('.dlg-title').styles(raw: {'font-size': '18px'}),
      css('.dlg-text').styles(raw: {'font-size': '14px'}),
      css('.dlg-actions').styles(
        flexDirection: .columnReverse,
        raw: {'padding': '16px 18px 20px'},
      ),
      css('.dlg-btn').styles(
        raw: {
          'flex': 'none',
          'width': '100%',
          'padding': '13px 16px',
        },
      ),
    ]),
  ];
}
