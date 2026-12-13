import 'package:cv_jaspr/model/dialog_step.dart';

const dialogSteps = <DialogStep>[
  DialogStep(
    title: 'Hú, tényleg legörgettél idáig? 🎉',
    text: 'Örülök, hogy végigolvastad a CV-met! Akarsz nekem munkát adni?',
    yes: 'Igen, jöhetsz! 💼',
    no: 'Nem, kösz',
  ),
  DialogStep(
    title: 'Naaa, kérlek! 🥺',
    text: 'Tudok Fluttert, és még a spagettikódot is rendbe teszem. Nagyon jó fej vagyok, ígérem!',
    yes: 'Jó, meggyőztél',
    no: 'Akkor is nem',
  ),
  DialogStep(
    title: 'Hozok kávét is! ☕',
    text: 'Meg saját széket, és nem eszem meg a hűtőből más kajáját. Csak az enyémet.',
    yes: 'Na jó, ez már komoly ajánlat',
    no: 'Még mindig nem',
  ),
  DialogStep(
    title: 'Nem lesz bug. 🐛',
    text: 'Jó, ez nem igaz, de legalább gyorsan kijavítom őket. És commitolok is, nem csak nézem.',
    yes: 'Felveszlek, na!',
    no: 'Hajthatatlan vagyok',
  ),
  DialogStep(
    title: 'Utolsó esély... 🙏',
    text: 'Térdre ereszkedek a Flutter widget fa előtt. Egyetlen setState, és minden jobb lehet!',
    yes: 'Jó, nyertél, felveszlek!',
    no: 'Mégis nem',
    dodge: 3,
  ),
  DialogStep(
    title: 'Jó, akkor mindegy, hagyjuk... 😢',
    text: 'Köszi, hogy legalább végigolvastad. Jó napot!',
    close: 'Bezár',
  ),
];
