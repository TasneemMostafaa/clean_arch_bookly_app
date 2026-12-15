
import 'package:bookly/Features/Home/data/data_sources/home_local_data_source.dart';
import 'package:bookly/Features/Home/data/data_sources/home_remote_data_source.dart';
import 'package:bookly/Features/Home/data/repos/home_repo_imp.dart';
import 'package:bookly/core/utils/api_service.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';


final getIt = GetIt.instance;
void setupServiceLocator(){

  getIt.registerSingleton<ApiService>(ApiService(Dio()));
  getIt.registerSingleton<HomeRepoImp>(HomeRepoImp(homeRemoteDataSource: HomeRemoteDataSourceImp(getIt.get<ApiService>()),
   homeLocalDataSource: HomeLocalDataSourceImp()));
}