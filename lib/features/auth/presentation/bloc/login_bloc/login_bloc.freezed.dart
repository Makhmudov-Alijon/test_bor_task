// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoginEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginEvent()';
}


}

/// @nodoc
class $LoginEventCopyWith<$Res>  {
$LoginEventCopyWith(LoginEvent _, $Res Function(LoginEvent) __);
}


/// Adds pattern-matching-related methods to [LoginEvent].
extension LoginEventPatterns on LoginEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _RequestForAnonymousToken value)?  requestForAnonymousToken,TResult Function( _RequestForCode value)?  requestForCode,TResult Function( _Login value)?  login,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RequestForAnonymousToken() when requestForAnonymousToken != null:
return requestForAnonymousToken(_that);case _RequestForCode() when requestForCode != null:
return requestForCode(_that);case _Login() when login != null:
return login(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _RequestForAnonymousToken value)  requestForAnonymousToken,required TResult Function( _RequestForCode value)  requestForCode,required TResult Function( _Login value)  login,}){
final _that = this;
switch (_that) {
case _RequestForAnonymousToken():
return requestForAnonymousToken(_that);case _RequestForCode():
return requestForCode(_that);case _Login():
return login(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _RequestForAnonymousToken value)?  requestForAnonymousToken,TResult? Function( _RequestForCode value)?  requestForCode,TResult? Function( _Login value)?  login,}){
final _that = this;
switch (_that) {
case _RequestForAnonymousToken() when requestForAnonymousToken != null:
return requestForAnonymousToken(_that);case _RequestForCode() when requestForCode != null:
return requestForCode(_that);case _Login() when login != null:
return login(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  requestForAnonymousToken,TResult Function( String phoneNumber)?  requestForCode,TResult Function( String phoneNumber,  String code)?  login,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RequestForAnonymousToken() when requestForAnonymousToken != null:
return requestForAnonymousToken();case _RequestForCode() when requestForCode != null:
return requestForCode(_that.phoneNumber);case _Login() when login != null:
return login(_that.phoneNumber,_that.code);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  requestForAnonymousToken,required TResult Function( String phoneNumber)  requestForCode,required TResult Function( String phoneNumber,  String code)  login,}) {final _that = this;
switch (_that) {
case _RequestForAnonymousToken():
return requestForAnonymousToken();case _RequestForCode():
return requestForCode(_that.phoneNumber);case _Login():
return login(_that.phoneNumber,_that.code);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  requestForAnonymousToken,TResult? Function( String phoneNumber)?  requestForCode,TResult? Function( String phoneNumber,  String code)?  login,}) {final _that = this;
switch (_that) {
case _RequestForAnonymousToken() when requestForAnonymousToken != null:
return requestForAnonymousToken();case _RequestForCode() when requestForCode != null:
return requestForCode(_that.phoneNumber);case _Login() when login != null:
return login(_that.phoneNumber,_that.code);case _:
  return null;

}
}

}

/// @nodoc


class _RequestForAnonymousToken implements LoginEvent {
  const _RequestForAnonymousToken();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestForAnonymousToken);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginEvent.requestForAnonymousToken()';
}


}




/// @nodoc


class _RequestForCode implements LoginEvent {
  const _RequestForCode({required this.phoneNumber});
  

 final  String phoneNumber;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestForCodeCopyWith<_RequestForCode> get copyWith => __$RequestForCodeCopyWithImpl<_RequestForCode>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestForCode&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber));
}


@override
int get hashCode => Object.hash(runtimeType,phoneNumber);

@override
String toString() {
  return 'LoginEvent.requestForCode(phoneNumber: $phoneNumber)';
}


}

/// @nodoc
abstract mixin class _$RequestForCodeCopyWith<$Res> implements $LoginEventCopyWith<$Res> {
  factory _$RequestForCodeCopyWith(_RequestForCode value, $Res Function(_RequestForCode) _then) = __$RequestForCodeCopyWithImpl;
@useResult
$Res call({
 String phoneNumber
});




}
/// @nodoc
class __$RequestForCodeCopyWithImpl<$Res>
    implements _$RequestForCodeCopyWith<$Res> {
  __$RequestForCodeCopyWithImpl(this._self, this._then);

  final _RequestForCode _self;
  final $Res Function(_RequestForCode) _then;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? phoneNumber = null,}) {
  return _then(_RequestForCode(
phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Login implements LoginEvent {
  const _Login({required this.phoneNumber, required this.code});
  

 final  String phoneNumber;
 final  String code;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginCopyWith<_Login> get copyWith => __$LoginCopyWithImpl<_Login>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Login&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode => Object.hash(runtimeType,phoneNumber,code);

@override
String toString() {
  return 'LoginEvent.login(phoneNumber: $phoneNumber, code: $code)';
}


}

/// @nodoc
abstract mixin class _$LoginCopyWith<$Res> implements $LoginEventCopyWith<$Res> {
  factory _$LoginCopyWith(_Login value, $Res Function(_Login) _then) = __$LoginCopyWithImpl;
@useResult
$Res call({
 String phoneNumber, String code
});




}
/// @nodoc
class __$LoginCopyWithImpl<$Res>
    implements _$LoginCopyWith<$Res> {
  __$LoginCopyWithImpl(this._self, this._then);

  final _Login _self;
  final $Res Function(_Login) _then;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? phoneNumber = null,Object? code = null,}) {
  return _then(_Login(
phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$LoginState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState()';
}


}

/// @nodoc
class $LoginStateCopyWith<$Res>  {
$LoginStateCopyWith(LoginState _, $Res Function(LoginState) __);
}


/// Adds pattern-matching-related methods to [LoginState].
extension LoginStatePatterns on LoginState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Authorized value)?  authorized,TResult Function( _UnAuthorized value)?  unAuthorized,TResult Function( _Otp value)?  otp,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Authorized() when authorized != null:
return authorized(_that);case _UnAuthorized() when unAuthorized != null:
return unAuthorized(_that);case _Otp() when otp != null:
return otp(_that);case _Error() when error != null:
return error(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Authorized value)  authorized,required TResult Function( _UnAuthorized value)  unAuthorized,required TResult Function( _Otp value)  otp,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Authorized():
return authorized(_that);case _UnAuthorized():
return unAuthorized(_that);case _Otp():
return otp(_that);case _Error():
return error(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Authorized value)?  authorized,TResult? Function( _UnAuthorized value)?  unAuthorized,TResult? Function( _Otp value)?  otp,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Authorized() when authorized != null:
return authorized(_that);case _UnAuthorized() when unAuthorized != null:
return unAuthorized(_that);case _Otp() when otp != null:
return otp(_that);case _Error() when error != null:
return error(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  authorized,TResult Function()?  unAuthorized,TResult Function()?  otp,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Authorized() when authorized != null:
return authorized();case _UnAuthorized() when unAuthorized != null:
return unAuthorized();case _Otp() when otp != null:
return otp();case _Error() when error != null:
return error(_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  authorized,required TResult Function()  unAuthorized,required TResult Function()  otp,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Authorized():
return authorized();case _UnAuthorized():
return unAuthorized();case _Otp():
return otp();case _Error():
return error(_that.message);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  authorized,TResult? Function()?  unAuthorized,TResult? Function()?  otp,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Authorized() when authorized != null:
return authorized();case _UnAuthorized() when unAuthorized != null:
return unAuthorized();case _Otp() when otp != null:
return otp();case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements LoginState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState.initial()';
}


}




/// @nodoc


class _Authorized implements LoginState {
  const _Authorized();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Authorized);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState.authorized()';
}


}




/// @nodoc


class _UnAuthorized implements LoginState {
  const _UnAuthorized();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnAuthorized);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState.unAuthorized()';
}


}




/// @nodoc


class _Otp implements LoginState {
  const _Otp();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Otp);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState.otp()';
}


}




/// @nodoc


class _Error implements LoginState {
  const _Error(this.message);
  

 final  String message;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'LoginState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $LoginStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
