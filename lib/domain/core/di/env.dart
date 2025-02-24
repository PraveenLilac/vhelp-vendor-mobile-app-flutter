import 'dart:ui';
import 'package:flutter/widgets.dart';
import 'package:rive/rive.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';

import '../../../application/core/app_details.dart';
import '../../../application/core/utils/logger.dart';
import 'injection.dart';

/// An abstract class representing the environment configuration for the application.
///
/// The [Env] class defines the basic structure for environment configurations. It provides
/// a way to initialize and configure different environments (e.g., Staging, Production, Development).
///
/// Subclasses of [Env] should specify the environment's domain URL and handle any specific
/// configuration or initialization needed for that environment.
///
/// Example usage:
/// ```dart
/// void main() {
///   Env env = StagingEnv('staging');
///   print(env); // Outputs: Staging
/// }
/// ```
abstract class Env {
  /// The base URL for the domain in this environment.
  final String domainUrl;

  /// The name of the environment (e.g., 'staging', 'production').
  final String env;

  /// A static instance of the [Env] class that represents the current environment.
  static late Env instance;

  /// Creates an instance of [Env] with the specified [env] and [domainUrl].
  ///
  /// Initializes the environment and logs the domain URL.
  ///
  /// Parameters:
  /// - [env]: The name of the environment.
  /// - [domainUrl]: The base URL for the domain in this environment.
  Env({
    required this.env,
    required this.domainUrl,
  }) {
    boot();
  }

  /// Initializes the environment.
  ///
  /// This method sets up the environment by initializing time zones and logging the domain URL.
  /// It also assigns the current instance to the static [instance] variable.
  void boot() async {
    // await dotenv.load(fileName: '.env');

    instance = this;
    // Logger.logSuccess(await InAppPurchase.instance.countryCode());

    // sl<ProgressEventSubscriber>().subscribeToEvents(sl<ProgressEventBus>());

    Logger.logInfo('Domain Url: $domainUrl');
    await Workmanager().initialize(callbackDispatcher, isInDebugMode: false);
  }
}

@pragma('vm:entry-point')
void callbackDispatcher() async {
  WidgetsFlutterBinding.ensureInitialized();

  DartPluginRegistrant.ensureInitialized();

  await configureDependency(env: AppDetails.env);

  // Workmanager().executeTask((task, inputData) async {
  //   debugPrint('Executing background task: $task');

    // try {
    //   final iAuthFacade = sl<IAuthenticationFacade>();
    //   final iHomeFacade = sl<IHomeFacade>();
    //
    //   final result = iAuthFacade.getUserDetailsFromLocalDB();
    //
    //   return result.fold((l) => true, (user) async {
    //     final result = await iHomeFacade.removeLocation(user.id);
    //
    //     return result.isRight();
    //   });
    // } catch (e, stacktrace) {
    //   debugPrint('Background task failed: $e\n$stacktrace');
    //   return false;
    // }
  // });
}
