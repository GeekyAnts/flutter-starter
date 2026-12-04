import 'package:codebase_app/domain/data/models/models.dart';
import 'package:codebase_app/domain/network/network.dart';

class UserRemoteDataSource {
  final Network network;

  UserRemoteDataSource({required this.network});

  Future<UserModel> getUserInfo() async {
    ApiResponse apiResponse = await network.get(url: ApiConstant.getUserInfo);
    if (apiResponse.isSuccess) {
      return UserModel.fromJson(apiResponse.data);
    }
    return Future.error(apiResponse.message);
  }
}
