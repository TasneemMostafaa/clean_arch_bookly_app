import 'package:dio/dio.dart';

abstract class Failure {
  final String message;

  new(this.message);
}

class ServerFailure extends Failure{
  new(super.message);

  factory ServerFailure.fromDioException(DioException e){
    switch(e.type){
      
      case DioExceptionType.connectionTimeout:
       return ServerFailure('Connection timeout with Api Server');

      case DioExceptionType.sendTimeout:
        return ServerFailure('Send timeout with Api Server');

      case DioExceptionType.receiveTimeout:
        return ServerFailure('Recieve timeout with Api Server');

      case DioExceptionType.badCertificate:
        return ServerFailure('Bad certificate with Api Server');

      case DioExceptionType.badResponse:
       return ServerFailure.fromResponse(e.response!.statusCode!, e.response!.data);

      case DioExceptionType.cancel:
        return ServerFailure('Request to Api Server was canceled');

      case DioExceptionType.connectionError:
        return ServerFailure('No Internet Connection');

      case DioExceptionType.unknown:
        return ServerFailure('Unexpected error, please try again!');

      case DioExceptionType.transformTimeout:
        return ServerFailure('Transform timeout with Api Server');
    }
  }

  factory ServerFailure.fromResponse(int statusCode, dynamic response){
    if(statusCode == 400 || statusCode == 401 || statusCode == 403){
      return ServerFailure(response['error']['message']);
    }
    else if(statusCode==404){
      return ServerFailure('Your request not found, please try again later!');
    }
    else if(statusCode == 500){
      return ServerFailure('Internal Server error, please try again later!');
    }
    else{
      return ServerFailure('Opps.. There was an error, please try again');
    }
  }

}
