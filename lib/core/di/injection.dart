import 'package:get_it/get_it.dart';
import '../../services/ble_service.dart';
import '../../services/permission_service.dart';
import '../../data/repositories/ble_repository_impl.dart';
import '../../presentation/blocs/scanner/scanner_bloc.dart';
import '../../presentation/blocs/device/device_bloc.dart';
import '../../presentation/blocs/characteristics/characteristics_bloc.dart';
import '../../presentation/blocs/logs/logs_bloc.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<BleService>(() => BleService());
  getIt.registerLazySingleton<PermissionService>(() => PermissionService());
  getIt.registerLazySingleton<BleRepositoryImpl>(
    () => BleRepositoryImpl(getIt<BleService>(), getIt<PermissionService>()),
  );
  getIt.registerFactory<ScannerBloc>(() => ScannerBloc(getIt<BleRepositoryImpl>()));
  getIt.registerFactory<DeviceBloc>(() => DeviceBloc(getIt<BleRepositoryImpl>()));
  getIt.registerFactory<CharacteristicsBloc>(() => CharacteristicsBloc(getIt<BleRepositoryImpl>()));
  getIt.registerLazySingleton<LogsBloc>(() => LogsBloc(getIt<BleRepositoryImpl>()));
}
