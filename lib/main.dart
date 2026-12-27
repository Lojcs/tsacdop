import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalMaterialLocalizations;
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'core/state/meta_state.dart';
import 'feature/intro/widget/app_intro.dart';

import 'generated/l10n.dart';
import 'feature/home/widget/home.dart';
import 'feature/settings/state/setting_state.dart';
import 'core/misc/logger.dart';
import 'core/extension/extension_helper.dart';

Future main() async {
  await Logger.instance.run(() async {
    await Logger.instance.log("App started.");
    GoogleFonts.config.allowRuntimeFetching = false;
    LicenseRegistry.addLicense(() async* {
      final license = await rootBundle.loadString(
        'assets/google_fonts/OFL.txt',
      );
      yield LicenseEntryWithLineBreaks(['google_fonts'], license);
    });

    timeDilation = 1.0;
    WidgetsFlutterBinding.ensureInitialized();

    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.transparent,
        statusBarColor: Colors.transparent,
      ),
    );

    final MetaState meta = await .create();
    await Logger.instance.log("Ready to run ui.");
    runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(
            value: meta.settingState as SettingState,
          ),
          ChangeNotifierProvider.value(value: meta.podcastState),
          ChangeNotifierProvider.value(value: meta.episodeState),
          ChangeNotifierProvider.value(value: meta.downloadState),
          ChangeNotifierProvider.value(value: meta.audioState),
        ],
        child: MyApp(),
      ),
    );
    // await SystemChrome.setPreferredOrientations(
    //     [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    Logger.instance.log("Building ui.");
    return Selector<
      SettingState,
      ({
        Locale? localeOverride,
        ThemeMode themeMode,
        bool useSystemAccent,
        bool trueBlack,
        ThemeData lightTheme,
        ThemeData darkTheme,
        ThemeData blackTheme,
      })
    >(
      selector: (_, setting) => (
        localeOverride: setting.localeOverride.get(),
        themeMode: setting.themeMode.get(),
        useSystemAccent: setting.useSystemAccentColor.get(),
        trueBlack: setting.trueBlack.get(),
        lightTheme: setting.lightTheme,
        darkTheme: setting.darkTheme,
        blackTheme: setting.blackTheme,
      ),
      builder: (context, data, _) {
        return MaterialApp(
          themeMode: data.themeMode,
          debugShowCheckedModeBanner: false,
          title: 'Tsacdop',
          theme: data.lightTheme,
          darkTheme: data.trueBlack ? data.blackTheme : data.darkTheme,
          localizationsDelegates: [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          locale: data.localeOverride,
          supportedLocales: S.delegate.supportedLocales,
          home: context.settingState.showIntro.get()
              ? SlideIntro(goto: Goto.home)
              : Home(),
        );
      },
    );
  }
}
