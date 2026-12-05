//наверное стоило бы доделать инкапсуляцию но хз мы все равно SOLID нарушаем
import 'package:lib_api/api/api_lib.dart';
import 'package:dio/dio.dart';
import 'package:lib_api/models/login_request_model.dart';
import 'package:lib_api/models/login_response_model/login_response_model.dart';
import 'package:lib_api/models/register_request_model.dart';
import 'package:lib_api/models/register_response_model/register_response_model.dart';
import 'package:lib_api/models/user_data_response_model.dart';
import 'package:shared_preferences/shared_preferences.dart';



//это как шаблон его аучить надо
abstract class UserAbstraction {
  //это будем вызывать непосредественно в приложении
  Future<LoginResponseModel> logIn(String email, String password);
  Future<RegisterResponseModel> registerMe(
    String email,
    String password,
    String phone,
    String username,
    String fullName,
  );
  Future<UserDataResponseModel> getUserData();
}

class NetworkUserInfoRepository implements UserAbstraction{

  // а всю внутреннюю кухню приложению видеть неоязательно
  NetworkUserInfoRepository(this._api);

  final ApiLib _api;

//для каждой функции делаем свою внутреннюю реализацию с обработкой ошибок
  @override
  Future<LoginResponseModel> logIn(String email,String password) async{
    try{
      final response =  await _api.loginIn(LoginRequestModel(
        email: email,
        password: password,
      ));

      // Открыли память телефона и записали токен
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', response.accessToken ?? ''); 



      return response;
    } on DioException catch (error){
      // Достаем сообщение от сервера, если оно есть, иначе пишем статус-код
      final message = error.response?.data?['message'] ?? 'Ошибка сети: ${error.response?.statusCode}';
      throw Exception(message);
    }
  }



  @override
  Future<RegisterResponseModel> registerMe(
    String email,
    String password,
    String phone,
    String username,
    String fullName
  )async{
    try{
     final response = await _api.registerMe(RegisterRequestModel(
        email:email,
        password: password,
        phone: phone,
        username: username,
        fullName: fullName
      ));

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', response.accessToken ?? ''); 



      return response;


    } on DioException catch (error){
      // Достаем сообщение от сервера, если оно есть, иначе пишем статус-код
      final message = error.response?.data?['message'] ?? 'Ошибка сети: ${error.response?.statusCode}';
      throw Exception(message);
    }
  }
  

  @override
  Future<UserDataResponseModel> getUserData()async{
    try{


      //берем строчку из памяти телефона
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');


      final response = await _api.getUserData("Bearer ${token}"); 


      return response;
    } on DioException catch(error){
      final message = error.response?.data?['message'] ?? 'Ошибка сети: ${error.response?.statusCode}';
      throw Exception(message);
    }
  }

}