import 'package:cv_jaspr/core/dialog_steps.dart';
import 'package:cv_jaspr/logic/indicator/indicator_logic.dart';
import 'package:cv_jaspr/model/dialog_step.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';

class HiringDialog extends StatelessComponent {
  const HiringDialog({super.key});

  @override
  Component build(BuildContext context) {
    final stepValue = context.watch(indicatorLogic.select((s) => s.step));
    final style = context.watch(indicatorLogic.select((s) => s.dodgerStyle));
    final isHiringOpen = context.watch(indicatorLogic.select((s) => s.isHiringOpen));
    final isMuted = context.watch(indicatorLogic.select((s) => s.isMuted));

    final step = dialogSteps[stepValue];

    return div(
      id: 'dlgOverlay',
      classes: isHiringOpen ? 'dlg-overlay open' : 'dlg-overlay',
      attributes: const {
        'role': 'dialog',
        'aria-modal': 'true',
        'aria-labelledby': 'dlgTitle',
      },
      [
        div(
          id: 'dlgBox',
          classes: 'dlg',
          attributes: {if (style != null) 'style': style},
          [
            div(classes: 'dlg-bar', [
              span([
                .text('// dialog ${stepValue + 1}/${dialogSteps.length}'),
              ]),
              span([
                .text('hiring.dart'),
                button(
                  id: 'dlgMute',
                  classes: 'dlg-mute',
                  attributes: const {
                    'type': 'button',
                    'aria-label': 'Hang be/ki',
                  },
                  onClick: () => context.read(indicatorLogic.notifier).toggleMute(),
                  [.text(isMuted ? '🔇' : '🔊')],
                ),
              ]),
            ]),
            div(classes: 'dlg-body', [
              h3(id: 'dlgTitle', classes: 'dlg-title', [
                .text(step.title),
              ]),
              p(id: 'dlgText', classes: 'dlg-text', [.text(step.text)]),
            ]),
            div(id: 'dlgActions', classes: 'dlg-actions', _actions(context, stepValue, step)),
          ],
        ),
      ],
    );
  }

  List<Component> _actions(BuildContext context, int currentStep, DialogStep step) {
    if (step.close != null) {
      return [
        button(
          key: ValueKey('close-$currentStep'),
          classes: 'dlg-btn yes',
          attributes: const {'type': 'button'},
          onClick: () => context.read(indicatorLogic.notifier).closeHiringDialog(),
          [.text(step.close!)],
        ),
      ];
    }

    final dodging = step.dodge != null;
    return [
      button(
        key: ValueKey('no-$currentStep'),
        id: dodging ? 'dlgNo' : null,
        classes: 'dlg-btn no',
        attributes: const {'type': 'button'},
        onClick: () => context.read(indicatorLogic.notifier).nextStep(),
        events: dodging
            ? {
                'pointerenter': (e) => context.read(indicatorLogic.notifier).onNoEnter(e),
                'pointerleave': (e) => context.read(indicatorLogic.notifier).onNoLeave(e),
                'pointerdown': (e) => context.read(indicatorLogic.notifier).onNoDown(e),
              }
            : null,
        [.text(step.no!)],
      ),
      button(
        key: ValueKey('yes-$currentStep'),
        classes: 'dlg-btn yes',
        attributes: const {'type': 'button'},
        onClick: () => context.read(indicatorLogic.notifier).accept(),
        [.text(step.yes!)],
      ),
    ];
  }
}
