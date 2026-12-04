import 'package:codebase_app/domain/data/models/models.dart';
import 'package:codebase_app/utils/shared_preference.dart';

class UserLocalDataSource {
  Future<UserModel?> getUserInfo() {
    return SharedPreferenceUtil.getUserInfo();
  }

  Future<bool> saveTokenInfo(AuthModel authModel) async {
    try {
      await SharedPreferenceUtil.saveAccessToken(authModel.accessToken);
      await SharedPreferenceUtil.saveRefreshToken(authModel.refreshToken);

      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> saveUserInfo(UserModel userModel) async {
    try {
      return await SharedPreferenceUtil.saveUserInfo(userModel);
    } catch (e) {
      return false;
    }
  }
}
