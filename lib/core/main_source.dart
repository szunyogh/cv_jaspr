/// A főoszlop "kódja". Az email, telefon, URL-ek és a PDF neve automatikusan
/// linkké válik (lásd links.dart).
const mainSource = r'''
/// Flutter-focused mobile developer.
/// 5 years of practice in iOS/Android/PWA development,
/// native integrations, and deployment processes.

class ApplicantProfile {
  final String name = 'Szunyogh Tamás';
  final String title = 'Flutter / Mobilalkalmazás-fejlesztő';
  final String location = 'Budapest';
  final String email = 'tamasszunyogh60@gmail.com';
  final String phone = '+36 70 385 9821';
  final String linkedIn =
      'https://www.linkedin.com/in/tamas-richard-szunyogh-191338214/';
  final stopwatchReferences = <String>[
      'https://apps.apple.com/hu/app/szstopwatch/id6819005726',
      'https://play.google.com/store/apps/details?id=com.szunyoghtamas.stopwatch',
      'https://github.com/szunyogh/stopwatch',
  ];
  // az algoritmusoknak: unalmas, sima szöveg, hogy ne kapjanak sztrókot
  final machineReadable = 'ats_safety_cv.pdf';
}

class AboutMe {
  final String shortDescription =
      'Flutter-fókuszú mobilfejlesztőként 5 év szakmai tapasztalatom van iOS, Android és PWA projektekben - natív '
      'Swift/Kotlin integrációktól kezdve App Store és Google Play publikációkig. Törekszem a tiszta, jól '
      'strukturált kódra, és fontos számomra, hogy amit építek, az valódi értéket teremtsen a felhasználóknak és '
      'az üzletnek egyaránt. Önállóan és csapatban is hatékonyan dolgozom, és az új technológiákhoz is gyorsan alkalmazkodom.';
}

/// Professional experience
/// Recent jobs and freelance projects in Dart style.

class ProfessionalExperience {
  void voxInfoKft() {
    final period = '2025.02 - 2026.02';
    final company = 'VoxInfo Kft.';
    final position = 'Flutter fejlesztő';
    final technologies = <String>[
      'Flutter', 'iOS_Android', 'Swift_Kotlin',
    ];
    final description =
        'A VoxPay mobilalkalmazást fejlesztettem, karbantartottam és javítottam Flutterben, natív Swift és Kotlin '
        'integrációkkal kiegészítve. Emellett az App Store és a Google Play publikációs (deploy) folyamatokért is én feleltem.';
  }

  void selfEmployed() {
    final period = '2022.06 - 2025.02';
    final company = 'Egyéni vállalkozó';
    final position = 'Mobil és webapp fejlesztő';
    final technologies = <String>[
      'Flutter', 'iOS_Android', 'PWA', 'Swift_Kotlin', 'SwiftUI',
      'NestJS REST API', 'JavaScript_TypeScript', 'PostgreSQL',
    ];
    final description =
        'iOS és Android alkalmazásokat, valamint PWA megoldásokat fejlesztettem Flutterben cégek és magánszemélyek számára. '
        'Natív UI és Swift/Kotlin integrációkat valósítottam meg – mint például geofencing, háttérszolgáltatások, '
        'vagy RevolutPay. Emellett egy natív iOS alkalmazást is építettem SwiftUI-ban (AbsolutelyWoman), '
        'nehezen karbantartható kódbázisokat refaktoráltam, valamint kisebb NestJS REST API backendeket is fejlesztettem.';
  }

  void gamerpro() {
    final period = '2021.08 - 2021.11';
    final company = 'Gamerpro';
    final position = 'Mobil alkalmazás fejlesztő';
    final technologies = <String>[
      'Flutter', 'iOS_Android', 'Web', 'gRPC',
    ];
    final description =
        'Részt vettem egy belső, cross-platform (iOS, Android és web) alkalmazás fejlesztésében, '
        'ahol a Flutter mellett gRPC-t is használtunk.';
  }

  void reactivo() {
    final period = '2021.02 - 2021.06';
    final company = 'Reactivo';
    final position = 'Mobil alkalmazás fejlesztő';
    final technologies = <String>[
      'Flutter', 'iOS_Android',
    ];
    final description =
        'Cross-platform mobilalkalmazásokat fejlesztettem Flutterben, belső projektekhez és ügyfelek számára.';
  }
}

/// Additional experience, education, and language skills
/// In a shortened, employer-friendly format.

class ProfessionalExperienceContinued {
  void appsolutionKft() {
    final period = '2020.08 - 2021.01';
    final company = 'Appsolution Kft. (App-arak.hu)';
    final position = 'Mobil alkalmazás fejlesztő';
    final technologies = <String>[
      'Flutter', 'iOS_Android', 'Swift_Kotlin',
    ];
    final description =
        'Flutter alapú mobilalkalmazások fejlesztése külső és belső projektekhez, natív Swift/Kotlin '
        'modulokkal kiegészítve. Munkám során rendszeresen használtam Xcode-ot és Android Studio-t.';
  }
}

class PreviousExperience {
  void csaladBaratOrszagBackend() {
    final period = '2019.12 - 2020.02';
    final company = 'Család Barát Ország';
    final position = 'Webfejlesztő (backend)';
    final technologies = <String>[
      'Laravel/PHP', 'MySQL', 'HTML/JavaScript',
    ];
    final description =
        'Backend webfejlesztési feladatokat láttam el Laravel keretrendszerben, amit kisebb frontend '
        'feladat (HTML, JavaScript) egészítettek ki.';
  }

  void programmingHobbyLearning() {
    final period = '2015 - 2019';
    final company = 'Önálló tanulás / gimnáziumi projektek';
    final position = 'Programozói alapok';
    final technologies = <String>[
      'Visual Studio', 'Xamarin', 'C#', 'Java',
    ];
    final description =
        'Informatika tagozatos tanulmányaim során önállóan mélyültem el a C# nyelvben: a konzolos programoktól '
        'kezdve az asztali GUI alkalmazásokon át a Xamarin alapú mobilfejlesztésig. Gyakorlóprojektjeim '
        'közé tartozott többek között rajzolóprogram, számológép és amőbajáték.';
  }
}

class Education {
  void vasvariPalHighSchool() {
    final institution = 'Nyíregyházi Vasvári Pál Gimnázium';
    final specialization = 'Informatika tagozat';
    final qualification = 'Érettségi';
    final period = '2015 - 2019';
  }

  void obudaUniversity() {
    final institution = 'Óbudai Egyetem';
    final faculty = 'Kandó Kálmán Villamosmérnöki Kar';
    final major = 'Villamosmérnök szak - megszakított tanulmányok';
    final period = '2019 - 2021';
  }
}

class LanguageSkills {
  final english =
      'Szakmai dokumentáció olvasása, írásos kommunikáció alap-középszinten | '
      'szóbeli kommunikáció fejlesztés alatt.';
  final german =
      'Passzív, alapszintű tudás; egyszerű kommunikációs '
      'helyzetekben használható.';
}

/// Ha idáig lejöttél, ember vagy, nem algoritmus.
/// A gépeknek szánt párja ennek a CV-nek: ats_safety_cv.pdf
/// A végén egy idézet vár, amit ők nem fognak értékelni.
''';
