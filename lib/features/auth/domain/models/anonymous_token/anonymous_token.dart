
import 'package:freezed_annotation/freezed_annotation.dart';

part 'anonymous_token.freezed.dart';
part 'anonymous_token.g.dart';

@freezed
abstract class TokenModel with _$TokenModel {
  const factory TokenModel({
    String? refreshToken,
    String? token,
  }) = _TokenModel;

  factory TokenModel.fromJson(Map<String, dynamic> json) => _$TokenModelFromJson(json);
}