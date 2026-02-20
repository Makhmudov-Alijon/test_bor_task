import 'package:test_bor_task/features/auth/domain/models/anonymous_token/anonymous_token.dart';
import 'package:test_bor_task/features/auth/domain/models/profile_model/profile_model.dart';


abstract class AuthRepository {

  Future<TokenModel> requestForAnonymousToken();

  Future<bool> requestForCode({required String phoneNumber});

  Future<TokenModel> login({required String phoneNumber,required String code});

  Future<ProfileModel> profile();

}
