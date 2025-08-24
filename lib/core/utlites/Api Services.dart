import 'dart:convert';

import 'package:http/http.dart' as http;

class Apiservices {

 Future<dynamic> Get ({required String endpoint})async {

   String _basUrl = "https://www.googleapis.com/books/v1/";
  http. Response response =await http.get(Uri.parse("$_basUrl$endpoint"));
   if(response.statusCode ==200){
     return jsonDecode(response.body);

   }
   else {

     throw Exception("Oops thare was an error ${response.statusCode}");
   }


 }

}