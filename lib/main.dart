import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_bloc/home_bloc_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_data_bloc/home_data_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/category_bloc/category_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/rest_history/rest_history_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/facade/i_authentication_facade.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/facade/i_homedata_facade.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/facade/i_profile_facade.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/facade/i_category_facade.dart';

import '../../presentation/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dropdown_alert/dropdown_alert.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'application/bloc/authentication/authentication_bloc.dart';
import 'application/core/app_details.dart';
import 'application/core/theme/app_theme.dart';
import 'domain/core/di/app_injection_module.dart';
import 'domain/core/di/injection.dart';

import 'application/bloc/profile/profile_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependency(env: AppDetails.env);
  // SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  await PermissionHandler.request();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var designSize = const Size(430, 932);
    return ScreenUtilInit(
        designSize: designSize,
        fontSizeResolver: (fontSize, instance) {
          final display = View.of(context).display;
          final screenSize = display.size / display.devicePixelRatio;
          final scaleWidth = screenSize.width / designSize.width;
          return fontSize * scaleWidth;
        },
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MultiBlocProvider(
              providers: [
                BlocProvider(
                  lazy: false,
                  create: (context) =>
                      AuthenticationBloc(sl<IAuthenticationRepository>()),
                ),
                BlocProvider(
                  lazy: false,
                  create: (context) => ProfileBloc(
                    sl<IProfileRepository>(),
                    sl<INotificationRepository>(),
                  ),
                ),
                BlocProvider(
                  lazy: false,
                  create: (context) => HomeDataBloc(
                    sl<IHomedataFacade>(),
                  ),
                ),
                BlocProvider(
                  lazy: false,
                  create: (context) => CategoryBloc(
                    sl<ICategoryFacade>(),
                  ),
                ),
                BlocProvider(
                  lazy: false,
                  create: (context) =>
                      HomeBlocBloc(), // <-- Register HomeBlocBloc here
                ),
                BlocProvider(
                  lazy: false,
                  create: (context) =>
                      RestHistoryBloc(), // <-- Register HomeBlocBloc here
                ),
              ],
              child: MaterialApp(
                navigatorKey: AppDetails.globalNavigatorKey,
                title: 'Base App',
                theme: AppTheme.themeData.copyWith(
                  visualDensity: VisualDensity.adaptivePlatformDensity,
                ),
                debugShowCheckedModeBanner: false,
                home: const SplashScreen(),
                builder: (context, child) {
                  const ScreenUtilInit();
                  return MediaQuery(
                    data: MediaQuery.of(context)
                        .copyWith(textScaler: const TextScaler.linear(1.0)),
                    child: Stack(
                      children: [
                        child!,
                        const DropdownAlert(),
                      ],
                    ),
                  );
                },
              ));
        });
  }
}
