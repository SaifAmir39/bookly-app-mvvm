abstract class Failer{
  String errormasge (){
    String error ="opps there was an error";
    return error;
  }

}
class BadRequestFailer extends Failer {
  @override
  String errorMessage() {
    return "400 Bad Request: The request was invalid.";
  }
}

class UnauthorizedFailer extends Failer {
  @override
  String errorMessage() {
    return "401 Unauthorized: Access is denied due to invalid credentials.";
  }
}

class NotFoundFailer extends Failer {
  @override
  String errorMessage() {
    return "404 Not Found: The requested resource was not found.";
  }
}

class InternalServerErrorFailer extends Failer {
  @override
  String errorMessage() {
    return "500 Internal Server Error: Something went wrong on the server.";
  }
}

