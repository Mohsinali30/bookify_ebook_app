
import 'package:bookify_app_flutter/data/response/status.dart';

class ApiResponse<t>{
   t ?data;
    Status ?status;
    String ?message;

   ApiResponse([this.data,this.status,this.message]);

   ApiResponse.loading() : status =Status.Loading;
   ApiResponse.Error(this.message) : status=Status.Error;
   ApiResponse.Success(this.data) : status=Status.Successful;


   String toString(){
     return "Status: $status \n Message: $message \n Data: $data";
   }

}