import 'package:api_lib/api/api_client.dart';


import 'package:api_lib/models/info_model.dart';
abstract class UserInfoRepository {
  Future<InfoModel> GetUserInfo(int id);
}

class NetworkUserInfoRepository implements UserInfoRepository {
  NetworkUserInfoRepository(this._api, this._token);
    
  final ApiClient _api;
  final String _token;

  @override
  Future<InfoModel> GetUserInfo(int id) =>
    _api.getUserInfo("Bearer "+ _token, id);
}
