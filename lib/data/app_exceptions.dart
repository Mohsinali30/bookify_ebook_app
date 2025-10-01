

class App_Exceptions implements Exception{

  final _message;
  final _prefix;
  App_Exceptions([this._message, this._prefix]);

  String toString(){
    return "$_message$_prefix";
  }
}

class Data_Fetch_Exception extends App_Exceptions{
  Data_Fetch_Exception([ String ?message])  : super(message,"Enable to fetch data");
}

class BadRequestException extends App_Exceptions{
  BadRequestException([ String ?message])  : super(message,"Invalid Request");
}
class UnauthorizedRequest extends App_Exceptions{
  UnauthorizedRequest([ String ?message])  : super(message," Unauthorized Request");
}

