// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shopping_app/core/di/regsiter_modules.dart' as _i503;
import 'package:shopping_app/core/helper/app_secure_storage.dart' as _i779;
import 'package:shopping_app/core/helper/startup_helper.dart' as _i16;
import 'package:shopping_app/feature/products_by_category/data/repo/products_by_category_data_source_imp.dart'
    as _i302;
import 'package:shopping_app/feature/products_by_category/data/repo/products_by_category_data_source_interface.dart'
    as _i789;
import 'package:shopping_app/feature/products_by_category/data/repo/products_by_category_repo_imp.dart'
    as _i608;
import 'package:shopping_app/feature/products_by_category/domain/repo/products_by_category_repo_interface.dart'
    as _i893;
import 'package:shopping_app/feature/products_by_category/domain/use_case/get_products_by_category_use_case.dart'
    as _i286;
import 'package:shopping_app/feature/products_by_category/presentation/view_model/products_by_category_cubit.dart'
    as _i329;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModules = _$RegisterModules();
    gh.factory<_i558.FlutterSecureStorage>(() => registerModules.storage);
    gh.lazySingleton<_i779.AppSecureStorage>(
      () => _i779.AppSecureStorage(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i16.StartupHelper>(
      () => _i16.StartupHelper(gh<_i779.AppSecureStorage>()),
    );
    gh.factory<_i789.ProductsByCategoryDataSourceInterface>(
      () => _i302.ProductsByCategoryDataSourceImp(gh<_i16.StartupHelper>()),
    );
    gh.factory<_i893.ProductsByCategoryRepoInterface>(
      () => _i608.ProductsByCategoryRepoImp(
        dataSource: gh<_i789.ProductsByCategoryDataSourceInterface>(),
      ),
    );
    gh.factory<_i286.GetProductsByCategoryUseCase>(
      () => _i286.GetProductsByCategoryUseCase(
        repo: gh<_i893.ProductsByCategoryRepoInterface>(),
      ),
    );
    gh.factory<_i329.ProductsByCategoryCubit>(
      () => _i329.ProductsByCategoryCubit(
        gh<_i286.GetProductsByCategoryUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModules extends _i503.RegisterModules {}
