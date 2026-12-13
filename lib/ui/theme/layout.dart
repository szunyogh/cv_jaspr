import 'package:jaspr/dom.dart';

class LayoutStyles {
  @css
  static List<StyleRule> get styles => [
    css('.page-container').styles(
      display: .flex,
      raw: {
        'width': '100%',
        'min-height': '100vh; min-height: 100dvh',
      },
    ),

    css('.sidebar').styles(
      raw: {
        'width': '520px',
        'flex-shrink': '0',
        'padding': '40px 30px',
        'background-color': 'var(--bg-sidebar)',
        'box-sizing': 'border-box',
        'overflow-wrap': 'anywhere',
      },
    ),

    css('.main-content', [
      css('&').styles(
        raw: {
          'position': 'relative',
          'flex-grow': '1',
          'padding': '40px 40px 40px 60px',
          'background-color': 'var(--bg-main)',
          'box-sizing': 'border-box',
          'overflow-wrap': 'anywhere',
        },
      ),
      css('&::before').styles(
        raw: {
          'content': '""',
          'position': 'absolute',
          'top': '0',
          'bottom': '0',
          'left': '20px',
          'width': '2px',
          'background':
              'repeating-linear-gradient(to bottom, '
              'var(--guide-color) 0 8px, transparent 8px 28px)',
        },
      ),
    ]),

    css('.mobile-bar, .drawer-scrim, .drawer-head').styles(display: .none),

    css.media(MediaQuery.screen(maxWidth: 1100.px), [
      css('.sidebar').styles(raw: {'width': '320px', 'padding': '32px 22px'}),
      css('.main-content', [
        css('&').styles(
          raw: {
            'min-width': '0',
            'padding': '32px 28px 40px 48px',
          },
        ),
        css('&::before').styles(raw: {'left': '16px'}),
      ]),
    ]),

    css.media(MediaQuery.screen(maxWidth: 700.px), [
      css('.main-content', [
        css('&').styles(raw: {'padding': '20px 12px 40px 28px'}),
        css('&::before').styles(raw: {'left': '12px'}),
      ]),

      css('.mobile-bar').styles(
        display: .flex,
        alignItems: .center,
        raw: {
          'gap': '12px',
          'position': 'sticky',
          'top': '0',
          'z-index': '800',
          'padding': '6px 12px',
          'min-height': '56px',
          'box-sizing': 'border-box',
          'background': 'var(--bg-sidebar)',
          'border-bottom': '1px solid var(--guide-color)',
        },
      ),
      css('.mb-btn').styles(
        raw: {
          'flex-shrink': '0',
          'width': '44px',
          'height': '44px',
          'font-size': '22px',
          'line-height': '1',
          'color': 'var(--accent-cyan)',
          'background': 'transparent',
          'border': '1px solid var(--guide-color)',
          'border-radius': '6px',
          'cursor': 'pointer',
        },
      ),
      css('.mb-text').styles(
        display: .flex,
        flexDirection: .column,
        raw: {
          'min-width': '0',
        },
      ),
      css('.mb-name').styles(
        raw: {
          'color': 'var(--text-strong)',
          'font-size': '15px',
          'font-weight': 'bold',
        },
      ),
      css('.mb-role').styles(
        raw: {
          'color': 'var(--text-dim)',
          'font-size': '11px',
        },
      ),
      css('.mb-name, .mb-role').styles(
        raw: {
          'white-space': 'nowrap',
          'overflow': 'hidden',
          'text-overflow': 'ellipsis',
        },
      ),

      css('.sidebar', [
        css('&').styles(
          raw: {
            'position': 'fixed',
            'top': '0',
            'bottom': '0',
            'left': '0',
            'width': 'min(86vw, 340px)',
            'z-index': '900',
            'padding': '0 20px 28px',
            'overflow-y': 'auto',
            'overscroll-behavior': 'contain',
            'transform': 'translateX(-100%)',
            'visibility': 'hidden',
            'transition': 'transform 0.25s ease, visibility 0s linear 0.25s',
          },
        ),
        css('&.open').styles(
          raw: {
            'transform': 'none',
            'visibility': 'visible',
            'box-shadow': '0 0 40px rgba(0, 0, 0, 0.7)',
            'transition': 'transform 0.25s ease',
          },
        ),
      ]),

      css('.drawer-head').styles(
        display: .flex,
        alignItems: .center,
        justifyContent: .spaceBetween,
        raw: {
          'position': 'sticky',
          'top': '0',
          'z-index': '1',
          'margin': '0 -20px 16px',
          'padding': '10px 20px',
          'background': 'var(--bg-sidebar)',
          'color': 'var(--syn-comment)',
          'font-style': 'italic',
          'font-size': '12px',
        },
      ),
      css('.drawer-close').styles(
        raw: {
          'width': '40px',
          'height': '40px',
          'font-size': '18px',
          'color': 'var(--text)',
          'background': 'transparent',
          'border': '1px solid var(--guide-color)',
          'border-radius': '6px',
          'cursor': 'pointer',
        },
      ),

      css('.drawer-scrim', [
        css('&').styles(
          display: .block,
          raw: {
            'position': 'fixed',
            'inset': '0',
            'z-index': '850',
            'background': 'rgba(0, 0, 0, 0.55)',
            'opacity': '0',
            'pointer-events': 'none',
            'transition': 'opacity 0.25s ease',
          },
        ),
        css('&.open').styles(raw: {'opacity': '1', 'pointer-events': 'auto'}),
      ]),

      css('body:has(.sidebar.open)').styles(raw: {'overflow': 'hidden'}),
    ]),
  ];
}
