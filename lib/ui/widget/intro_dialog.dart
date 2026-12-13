import 'package:cv_jaspr/core/config.dart';
import 'package:cv_jaspr/logic/indicator/indicator_logic.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';

class IntroDialog extends StatelessComponent {
  const IntroDialog({super.key});

  @override
  Component build(BuildContext context) {
    final logic = context.read(indicatorLogic.notifier);
    final isOpen = context.watch(indicatorLogic.select((state) => state.isOpen));

    print('IntroDialog build: isOpen=$isOpen');

    return div(
      id: 'introOverlay',
      classes: isOpen ? 'dlg-overlay open' : 'dlg-overlay',
      attributes: const {
        'role': 'dialog',
        'aria-modal': 'true',
        'aria-labelledby': 'introTitle',
      },
      [
        div(classes: 'dlg dlg-wide', [
          div(classes: 'dlg-bar', [
            span([.text('// figyelmeztetés')]),
            span([.text('warning.dart')]),
          ]),
          div(classes: 'dlg-body', [
            h3(id: 'introTitle', classes: 'dlg-title', [
              .text('Állj! Ez egy fejlesztős CV 🚧'),
            ]),
            p(classes: 'dlg-text', [
              .text(
                'Ez az önéltrajz kifejezetten szakmabelieknek készült: kódnak van álcázva, és csak a '
                'fejlesztők fogják érteni, mi folyik itt. Másnak zavaros lehet, mint egy beágyazott ternary operátor.',
              ),
            ]),
            p(classes: 'dlg-text', [
              .text(
                'Ha HR-es vagy, vagy az ATS-nek kell az önéltrajz, ne szenvedj, nyomd meg az első gombot: ott '
                'a normális, ATS-biztos CV, ami nem fogja megbolondítani a robotot.',
              ),
            ]),
            p(classes: 'dlg-text', [
              .text(
                'Ha nem vagy szakmabeli, de szeretnél egy jót röhögni, zárd be ezt az ablakot, és görgess az '
                'oldal aljára. Megéri. 🍿',
              ),
            ]),
            p(classes: 'dlg-text', [
              .text('És ha közben meggondolnád magad: a '),
              b([.text('machineReadable')]),
              .text(' szó alatt továbbra is ott vár az ATS-biztos CV.'),
            ]),
          ]),
          div(classes: 'dlg-actions', [
            button(
              id: 'introClose',
              classes: 'dlg-btn no',
              attributes: const {'type': 'button'},
              onClick: () => logic.close(),
              [.text('Maradok, kíváncsi vagyok a poénra 🍿')],
            ),
            a(
              id: 'introAts',
              classes: 'dlg-btn yes',
              href: atsCvUrl,
              attributes: const {
                'target': '_blank',
                'rel': 'noopener noreferrer',
                'autofocus': '',
              },
              events: {
                'click': (_) => logic.close(),
              },
              [.text('Mutasd az ATS-biztos CV-t 🤖')],
            ),
          ]),
        ]),
      ],
    );
  }
}
