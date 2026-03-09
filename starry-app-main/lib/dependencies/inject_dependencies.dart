import 'package:starry_app/dependencies/dependecies_production.dart';
import 'package:starry_app/dependencies/dependencies_dev.dart';

enum DevelopmentStatus { dev, staging, prod }

Future<void> injectDependencies({required DevelopmentStatus devStatus}) async {

  switch (devStatus) {
    case DevelopmentStatus.dev:
      await setupDependenciesDev();
      break;
    case DevelopmentStatus.staging:
      await setupDependenciesDev();
      break;
    case DevelopmentStatus.prod:
      await setupDependenciesProduction();
      break;
  }
}
