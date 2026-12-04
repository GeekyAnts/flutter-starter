import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scale_size/scale_size.dart';
import 'package:codebase_app/blocs/language_cubit.dart';
import 'package:codebase_app/blocs/theme_cubit.dart';
import 'package:codebase_app/constants/app_themes.dart';
import 'package:codebase_app/gen/i18n/generated_locales/l10n.dart';
import 'package:codebase_app/routes.dart';
import 'package:codebase_app/utils/navigator.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, String>(
      builder: (context, languageState) {
        ScaleSize.init(context, designWidth: 360, designHeight: 640);
        return BlocBuilder<ThemeCubit, String>(
          builder: (context, themeState) {
            return MaterialApp(
              key: ValueKey('${languageState}_$themeState'),
              debugShowCheckedModeBanner: false,
              navigatorObservers: [routeObserver],
              navigatorKey: NavigationService.instance.navigatorKey,
              localizationsDelegates: [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              locale: Locale(languageState),
              supportedLocales: AppLocalizations.delegate.supportedLocales,
              localeResolutionCallback: (locale, supportedLocales) =>
                  _localeCallback(locale, supportedLocales),
              initialRoute: Routes.initScreen(),
              theme: themeState == 'dark'
                  ? AppThemes.darkTheme
                  : AppThemes.lightTheme,
              onGenerateRoute: Routes.generateRoute,
            );
          },
        );
      },
    );
  }

  Locale _localeCallback(Locale? locale, Iterable<Locale> supportedLocales) {
    if (locale == null) {
      return supportedLocales.first;
    }
    // Check if the current device locale is supported
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return supportedLocale;
      }
    }
    // If the locale of the device is not supported, use the first one
    // from the list (japanese, in this case).
    return supportedLocales.first;
  }
}
