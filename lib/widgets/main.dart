import 'package:final_exam/common/theme/fonts.dart';
import 'package:final_exam/widgets/router.dart';
import 'package:final_exam/widgets/service_locator.dart';
import 'package:flashy_flushbar/flashy_flushbar_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localization/flutter_localization.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../app/modules/auth/controller/auth_controller.dart';
import '../common/config/notification.dart';
import '../common/theme/colors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final localization = FlutterLocalization.instance;
  await localization.ensureInitialized();

  final cache = PaintingBinding.instance.imageCache;
  cache.maximumSize = 400;
  cache.maximumSizeBytes = 128 << 20;

  const env = kReleaseMode || kProfileMode ? '.env.prod' : '.env';
  await dotenv.load(fileName: env);

  await GetStorage.init();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: primaryColor,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  );

  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  dependencyInjection();
  Get.put(sl.get<AuthController>(), permanent: true);

  localization.init(
    mapLocales: const [MapLocale('en', {}), MapLocale('id', {})],
    initLanguageCode: 'en',
  );
  localization.onTranslatedLanguage = (Locale? _) {};

  sl.get<GetStorage>().write('persistentDownloadButtonState', <String, int>{});

  runApp(const FinalExamApp());
}

class FinalExamApp extends StatelessWidget {
  const FinalExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localization = FlutterLocalization.instance;

    final supported = localization.supportedLocales.isNotEmpty
        ? localization.supportedLocales
        : const [Locale('en', 'US'), Locale('id', 'ID')];

    final delegates = localization.localizationsDelegates?.isNotEmpty == true
        ? localization.localizationsDelegates
        : const <LocalizationsDelegate<dynamic>>[
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: statusbarColor,
      child: FutureBuilder(
        future: LocalNotificationHandler.init(),
        builder: (context, snapshot) {
          return MaterialApp.router(
            builder: FlashyFlushbarProvider.init(),
            routerConfig: router,
            supportedLocales: supported,
            localizationsDelegates: delegates,
            locale: localization.currentLocale,
            title: 'Final Exam',
            theme: ThemeData(
              appBarTheme: AppBarTheme(
                backgroundColor: Colors.transparent,
                centerTitle: true,
                foregroundColor: whiteColor,
                iconTheme: const IconThemeData(color: blackColor),
                titleTextStyle: fontReguler.copyWith(
                  fontSize: 18,
                  color: blackColor,
                ),
              ),
              colorScheme: ColorScheme.light(
                error: errorColor,
                primary: primaryColor,
                secondary: secondaryColor,
                surface: backgroundColor,
              ),
              fontFamily: 'Poppins',
              hintColor: greyColor,
              indicatorColor: primaryColor,
              inputDecorationTheme: InputDecorationTheme(
                focusColor: primaryColor,
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: primaryColor, width: 2),
                ),
                hintStyle: fontReguler.copyWith(fontSize: 14, color: greyColor),
              ),
              primaryColor: primaryColor,
              useMaterial3: true,
              visualDensity: VisualDensity.comfortable,
            ),
          );
        },
      ),
    );
  }
}
