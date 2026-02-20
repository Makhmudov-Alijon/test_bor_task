import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:test_bor_task/core/di/injector_names.dart';
import 'package:test_bor_task/core/hosts/endpoints.dart';
import 'package:test_bor_task/features/auth/domain/models/anonymous_token/anonymous_token.dart';
import 'package:test_bor_task/features/auth/domain/models/profile_model/profile_model.dart';
import 'package:test_bor_task/features/auth/domain/repositories/auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl extends AuthRepository {
  AuthRepositoryImpl({
    required this.client,
    required this.endpoints,
    @Named(InjectorNames.publicClient) required this.publicClient,
  });

  final Dio client;
  final Dio publicClient;
  final Endpoints endpoints;

  @override
  Future<TokenModel> requestForAnonymousToken() async {
    try {
      final response = await publicClient.post(
        endpoints.authGraphql,
        data: {
          'query': r'''
          query AnonymousToken {
            anonymousToken {
              refreshToken
              token
            }
          }
        ''',
        },
      );

      final result = TokenModel.fromJson(
        response.data['data']['anonymousToken'],
      );

      return result;
    } on DioException catch (_) {
      rethrow;
    }
  }

  @override
  Future<bool> requestForCode({required String phoneNumber}) async {
    try {
      final phone =
          "998${phoneNumber.replaceAll(' ', '').replaceAll('(', '').replaceAll(')', '')}";
      final response = await publicClient.post(
        endpoints.authGraphql,
        data: {
          'query': r'''
        mutation Otp($phone: String!) {
          otp {
            createForPhone(phone: $phone)
          }
        }
      ''',
          'variables': {'phone': phone},
        },
      );
      final result = response.data['data']['otp']['createForPhone'];
      return result;
    } on DioException catch (_) {
      rethrow;
    }
  }

  @override
  Future<TokenModel> login({
    required String phoneNumber,
    required String code,
  }) async {
    try {
      final response = await publicClient.post(
        endpoints.authGraphql,
        data: {
          'query': r'''
      mutation LoginOrSignup($phone: String!,$pinCode: String!) {
        loginOrSignup(phone: $phone, pinCode: $pinCode){
         refreshToken
         token
        }
      }
    ''',
          'variables': {'phone': "998$phoneNumber", 'pinCode': code},
        },
      );
      final result = TokenModel.fromJson(
        response.data['data']['loginOrSignup'],
      );

      return result;
    } on DioException catch (_) {
      rethrow;
    }
  }

  @override
  Future<ProfileModel> profile() async {
    try {
      final response = await client.post(
        endpoints.profile,
        data: {
          'query': r'''
      query Profile {
    profile {
        addressLine
        birthDate
        email
        firstName
        gender
        id
        imageUrl
        language
        lastName
        patronymic
        phone
        username
    }
}
    ''',
        },
      );
      final result = ProfileModel.fromJson(response.data['data']['profile']);

      return result;
    } catch (_) {
      rethrow;
    }
  }
}
