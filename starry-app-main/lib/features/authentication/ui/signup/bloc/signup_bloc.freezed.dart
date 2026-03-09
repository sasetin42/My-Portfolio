// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'signup_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SignupEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignupEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SignupEvent()';
}


}

/// @nodoc
class $SignupEventCopyWith<$Res>  {
$SignupEventCopyWith(SignupEvent _, $Res Function(SignupEvent) __);
}


/// Adds pattern-matching-related methods to [SignupEvent].
extension SignupEventPatterns on SignupEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CreateAccount value)?  createAccount,TResult Function( _CreateAccountTextFieldChanged value)?  createAccountTextFieldChanged,TResult Function( _OtpSubmitted value)?  otpVerify,TResult Function( _ResendOtp value)?  otpResendRequested,TResult Function( _SetupAccount value)?  setupAccount,TResult Function( _UploadAvatar value)?  uploadAvatar,TResult Function( _FormFieldChanged value)?  formFieldChanged,TResult Function( _CheckRestoredAuthToken value)?  checkRestoreAuthToken,TResult Function( _OtpTextFieldChanged value)?  otpTextFieldChanged,TResult Function( _ClearSignupFlow value)?  clearSignupFlow,TResult Function( _ResetFlowStatus value)?  resetFlowStatus,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateAccount() when createAccount != null:
return createAccount(_that);case _CreateAccountTextFieldChanged() when createAccountTextFieldChanged != null:
return createAccountTextFieldChanged(_that);case _OtpSubmitted() when otpVerify != null:
return otpVerify(_that);case _ResendOtp() when otpResendRequested != null:
return otpResendRequested(_that);case _SetupAccount() when setupAccount != null:
return setupAccount(_that);case _UploadAvatar() when uploadAvatar != null:
return uploadAvatar(_that);case _FormFieldChanged() when formFieldChanged != null:
return formFieldChanged(_that);case _CheckRestoredAuthToken() when checkRestoreAuthToken != null:
return checkRestoreAuthToken(_that);case _OtpTextFieldChanged() when otpTextFieldChanged != null:
return otpTextFieldChanged(_that);case _ClearSignupFlow() when clearSignupFlow != null:
return clearSignupFlow(_that);case _ResetFlowStatus() when resetFlowStatus != null:
return resetFlowStatus(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CreateAccount value)  createAccount,required TResult Function( _CreateAccountTextFieldChanged value)  createAccountTextFieldChanged,required TResult Function( _OtpSubmitted value)  otpVerify,required TResult Function( _ResendOtp value)  otpResendRequested,required TResult Function( _SetupAccount value)  setupAccount,required TResult Function( _UploadAvatar value)  uploadAvatar,required TResult Function( _FormFieldChanged value)  formFieldChanged,required TResult Function( _CheckRestoredAuthToken value)  checkRestoreAuthToken,required TResult Function( _OtpTextFieldChanged value)  otpTextFieldChanged,required TResult Function( _ClearSignupFlow value)  clearSignupFlow,required TResult Function( _ResetFlowStatus value)  resetFlowStatus,}){
final _that = this;
switch (_that) {
case _CreateAccount():
return createAccount(_that);case _CreateAccountTextFieldChanged():
return createAccountTextFieldChanged(_that);case _OtpSubmitted():
return otpVerify(_that);case _ResendOtp():
return otpResendRequested(_that);case _SetupAccount():
return setupAccount(_that);case _UploadAvatar():
return uploadAvatar(_that);case _FormFieldChanged():
return formFieldChanged(_that);case _CheckRestoredAuthToken():
return checkRestoreAuthToken(_that);case _OtpTextFieldChanged():
return otpTextFieldChanged(_that);case _ClearSignupFlow():
return clearSignupFlow(_that);case _ResetFlowStatus():
return resetFlowStatus(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CreateAccount value)?  createAccount,TResult? Function( _CreateAccountTextFieldChanged value)?  createAccountTextFieldChanged,TResult? Function( _OtpSubmitted value)?  otpVerify,TResult? Function( _ResendOtp value)?  otpResendRequested,TResult? Function( _SetupAccount value)?  setupAccount,TResult? Function( _UploadAvatar value)?  uploadAvatar,TResult? Function( _FormFieldChanged value)?  formFieldChanged,TResult? Function( _CheckRestoredAuthToken value)?  checkRestoreAuthToken,TResult? Function( _OtpTextFieldChanged value)?  otpTextFieldChanged,TResult? Function( _ClearSignupFlow value)?  clearSignupFlow,TResult? Function( _ResetFlowStatus value)?  resetFlowStatus,}){
final _that = this;
switch (_that) {
case _CreateAccount() when createAccount != null:
return createAccount(_that);case _CreateAccountTextFieldChanged() when createAccountTextFieldChanged != null:
return createAccountTextFieldChanged(_that);case _OtpSubmitted() when otpVerify != null:
return otpVerify(_that);case _ResendOtp() when otpResendRequested != null:
return otpResendRequested(_that);case _SetupAccount() when setupAccount != null:
return setupAccount(_that);case _UploadAvatar() when uploadAvatar != null:
return uploadAvatar(_that);case _FormFieldChanged() when formFieldChanged != null:
return formFieldChanged(_that);case _CheckRestoredAuthToken() when checkRestoreAuthToken != null:
return checkRestoreAuthToken(_that);case _OtpTextFieldChanged() when otpTextFieldChanged != null:
return otpTextFieldChanged(_that);case _ClearSignupFlow() when clearSignupFlow != null:
return clearSignupFlow(_that);case _ResetFlowStatus() when resetFlowStatus != null:
return resetFlowStatus(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String email,  String password)?  createAccount,TResult Function()?  createAccountTextFieldChanged,TResult Function( String otp,  String email)?  otpVerify,TResult Function( String email)?  otpResendRequested,TResult Function()?  setupAccount,TResult Function( File? imageFile,  String? assetPath)?  uploadAvatar,TResult Function( String? firstName,  String? lastName,  String? email,  String? country,  String? gender,  bool? isTermsAccepted,  int? birthDay,  int? birthMonth,  int? birthYear)?  formFieldChanged,TResult Function()?  checkRestoreAuthToken,TResult Function()?  otpTextFieldChanged,TResult Function()?  clearSignupFlow,TResult Function( SignupFlow flowToReset)?  resetFlowStatus,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateAccount() when createAccount != null:
return createAccount(_that.email,_that.password);case _CreateAccountTextFieldChanged() when createAccountTextFieldChanged != null:
return createAccountTextFieldChanged();case _OtpSubmitted() when otpVerify != null:
return otpVerify(_that.otp,_that.email);case _ResendOtp() when otpResendRequested != null:
return otpResendRequested(_that.email);case _SetupAccount() when setupAccount != null:
return setupAccount();case _UploadAvatar() when uploadAvatar != null:
return uploadAvatar(_that.imageFile,_that.assetPath);case _FormFieldChanged() when formFieldChanged != null:
return formFieldChanged(_that.firstName,_that.lastName,_that.email,_that.country,_that.gender,_that.isTermsAccepted,_that.birthDay,_that.birthMonth,_that.birthYear);case _CheckRestoredAuthToken() when checkRestoreAuthToken != null:
return checkRestoreAuthToken();case _OtpTextFieldChanged() when otpTextFieldChanged != null:
return otpTextFieldChanged();case _ClearSignupFlow() when clearSignupFlow != null:
return clearSignupFlow();case _ResetFlowStatus() when resetFlowStatus != null:
return resetFlowStatus(_that.flowToReset);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String email,  String password)  createAccount,required TResult Function()  createAccountTextFieldChanged,required TResult Function( String otp,  String email)  otpVerify,required TResult Function( String email)  otpResendRequested,required TResult Function()  setupAccount,required TResult Function( File? imageFile,  String? assetPath)  uploadAvatar,required TResult Function( String? firstName,  String? lastName,  String? email,  String? country,  String? gender,  bool? isTermsAccepted,  int? birthDay,  int? birthMonth,  int? birthYear)  formFieldChanged,required TResult Function()  checkRestoreAuthToken,required TResult Function()  otpTextFieldChanged,required TResult Function()  clearSignupFlow,required TResult Function( SignupFlow flowToReset)  resetFlowStatus,}) {final _that = this;
switch (_that) {
case _CreateAccount():
return createAccount(_that.email,_that.password);case _CreateAccountTextFieldChanged():
return createAccountTextFieldChanged();case _OtpSubmitted():
return otpVerify(_that.otp,_that.email);case _ResendOtp():
return otpResendRequested(_that.email);case _SetupAccount():
return setupAccount();case _UploadAvatar():
return uploadAvatar(_that.imageFile,_that.assetPath);case _FormFieldChanged():
return formFieldChanged(_that.firstName,_that.lastName,_that.email,_that.country,_that.gender,_that.isTermsAccepted,_that.birthDay,_that.birthMonth,_that.birthYear);case _CheckRestoredAuthToken():
return checkRestoreAuthToken();case _OtpTextFieldChanged():
return otpTextFieldChanged();case _ClearSignupFlow():
return clearSignupFlow();case _ResetFlowStatus():
return resetFlowStatus(_that.flowToReset);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String email,  String password)?  createAccount,TResult? Function()?  createAccountTextFieldChanged,TResult? Function( String otp,  String email)?  otpVerify,TResult? Function( String email)?  otpResendRequested,TResult? Function()?  setupAccount,TResult? Function( File? imageFile,  String? assetPath)?  uploadAvatar,TResult? Function( String? firstName,  String? lastName,  String? email,  String? country,  String? gender,  bool? isTermsAccepted,  int? birthDay,  int? birthMonth,  int? birthYear)?  formFieldChanged,TResult? Function()?  checkRestoreAuthToken,TResult? Function()?  otpTextFieldChanged,TResult? Function()?  clearSignupFlow,TResult? Function( SignupFlow flowToReset)?  resetFlowStatus,}) {final _that = this;
switch (_that) {
case _CreateAccount() when createAccount != null:
return createAccount(_that.email,_that.password);case _CreateAccountTextFieldChanged() when createAccountTextFieldChanged != null:
return createAccountTextFieldChanged();case _OtpSubmitted() when otpVerify != null:
return otpVerify(_that.otp,_that.email);case _ResendOtp() when otpResendRequested != null:
return otpResendRequested(_that.email);case _SetupAccount() when setupAccount != null:
return setupAccount();case _UploadAvatar() when uploadAvatar != null:
return uploadAvatar(_that.imageFile,_that.assetPath);case _FormFieldChanged() when formFieldChanged != null:
return formFieldChanged(_that.firstName,_that.lastName,_that.email,_that.country,_that.gender,_that.isTermsAccepted,_that.birthDay,_that.birthMonth,_that.birthYear);case _CheckRestoredAuthToken() when checkRestoreAuthToken != null:
return checkRestoreAuthToken();case _OtpTextFieldChanged() when otpTextFieldChanged != null:
return otpTextFieldChanged();case _ClearSignupFlow() when clearSignupFlow != null:
return clearSignupFlow();case _ResetFlowStatus() when resetFlowStatus != null:
return resetFlowStatus(_that.flowToReset);case _:
  return null;

}
}

}

/// @nodoc


class _CreateAccount implements SignupEvent {
  const _CreateAccount(this.email, this.password);
  

 final  String email;
 final  String password;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateAccountCopyWith<_CreateAccount> get copyWith => __$CreateAccountCopyWithImpl<_CreateAccount>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateAccount&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,email,password);

@override
String toString() {
  return 'SignupEvent.createAccount(email: $email, password: $password)';
}


}

/// @nodoc
abstract mixin class _$CreateAccountCopyWith<$Res> implements $SignupEventCopyWith<$Res> {
  factory _$CreateAccountCopyWith(_CreateAccount value, $Res Function(_CreateAccount) _then) = __$CreateAccountCopyWithImpl;
@useResult
$Res call({
 String email, String password
});




}
/// @nodoc
class __$CreateAccountCopyWithImpl<$Res>
    implements _$CreateAccountCopyWith<$Res> {
  __$CreateAccountCopyWithImpl(this._self, this._then);

  final _CreateAccount _self;
  final $Res Function(_CreateAccount) _then;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,}) {
  return _then(_CreateAccount(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CreateAccountTextFieldChanged implements SignupEvent {
  const _CreateAccountTextFieldChanged();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateAccountTextFieldChanged);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SignupEvent.createAccountTextFieldChanged()';
}


}




/// @nodoc


class _OtpSubmitted implements SignupEvent {
  const _OtpSubmitted({required this.otp, required this.email});
  

 final  String otp;
 final  String email;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OtpSubmittedCopyWith<_OtpSubmitted> get copyWith => __$OtpSubmittedCopyWithImpl<_OtpSubmitted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OtpSubmitted&&(identical(other.otp, otp) || other.otp == otp)&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,otp,email);

@override
String toString() {
  return 'SignupEvent.otpVerify(otp: $otp, email: $email)';
}


}

/// @nodoc
abstract mixin class _$OtpSubmittedCopyWith<$Res> implements $SignupEventCopyWith<$Res> {
  factory _$OtpSubmittedCopyWith(_OtpSubmitted value, $Res Function(_OtpSubmitted) _then) = __$OtpSubmittedCopyWithImpl;
@useResult
$Res call({
 String otp, String email
});




}
/// @nodoc
class __$OtpSubmittedCopyWithImpl<$Res>
    implements _$OtpSubmittedCopyWith<$Res> {
  __$OtpSubmittedCopyWithImpl(this._self, this._then);

  final _OtpSubmitted _self;
  final $Res Function(_OtpSubmitted) _then;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? otp = null,Object? email = null,}) {
  return _then(_OtpSubmitted(
otp: null == otp ? _self.otp : otp // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ResendOtp implements SignupEvent {
  const _ResendOtp({required this.email});
  

 final  String email;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResendOtpCopyWith<_ResendOtp> get copyWith => __$ResendOtpCopyWithImpl<_ResendOtp>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResendOtp&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,email);

@override
String toString() {
  return 'SignupEvent.otpResendRequested(email: $email)';
}


}

/// @nodoc
abstract mixin class _$ResendOtpCopyWith<$Res> implements $SignupEventCopyWith<$Res> {
  factory _$ResendOtpCopyWith(_ResendOtp value, $Res Function(_ResendOtp) _then) = __$ResendOtpCopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class __$ResendOtpCopyWithImpl<$Res>
    implements _$ResendOtpCopyWith<$Res> {
  __$ResendOtpCopyWithImpl(this._self, this._then);

  final _ResendOtp _self;
  final $Res Function(_ResendOtp) _then;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(_ResendOtp(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SetupAccount implements SignupEvent {
  const _SetupAccount();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetupAccount);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SignupEvent.setupAccount()';
}


}




/// @nodoc


class _UploadAvatar implements SignupEvent {
  const _UploadAvatar({this.imageFile, this.assetPath});
  

 final  File? imageFile;
 final  String? assetPath;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadAvatarCopyWith<_UploadAvatar> get copyWith => __$UploadAvatarCopyWithImpl<_UploadAvatar>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadAvatar&&(identical(other.imageFile, imageFile) || other.imageFile == imageFile)&&(identical(other.assetPath, assetPath) || other.assetPath == assetPath));
}


@override
int get hashCode => Object.hash(runtimeType,imageFile,assetPath);

@override
String toString() {
  return 'SignupEvent.uploadAvatar(imageFile: $imageFile, assetPath: $assetPath)';
}


}

/// @nodoc
abstract mixin class _$UploadAvatarCopyWith<$Res> implements $SignupEventCopyWith<$Res> {
  factory _$UploadAvatarCopyWith(_UploadAvatar value, $Res Function(_UploadAvatar) _then) = __$UploadAvatarCopyWithImpl;
@useResult
$Res call({
 File? imageFile, String? assetPath
});




}
/// @nodoc
class __$UploadAvatarCopyWithImpl<$Res>
    implements _$UploadAvatarCopyWith<$Res> {
  __$UploadAvatarCopyWithImpl(this._self, this._then);

  final _UploadAvatar _self;
  final $Res Function(_UploadAvatar) _then;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? imageFile = freezed,Object? assetPath = freezed,}) {
  return _then(_UploadAvatar(
imageFile: freezed == imageFile ? _self.imageFile : imageFile // ignore: cast_nullable_to_non_nullable
as File?,assetPath: freezed == assetPath ? _self.assetPath : assetPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _FormFieldChanged implements SignupEvent {
  const _FormFieldChanged({this.firstName, this.lastName, this.email, this.country, this.gender, this.isTermsAccepted, this.birthDay, this.birthMonth, this.birthYear});
  

 final  String? firstName;
 final  String? lastName;
 final  String? email;
 final  String? country;
 final  String? gender;
 final  bool? isTermsAccepted;
 final  int? birthDay;
 final  int? birthMonth;
 final  int? birthYear;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FormFieldChangedCopyWith<_FormFieldChanged> get copyWith => __$FormFieldChangedCopyWithImpl<_FormFieldChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FormFieldChanged&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.country, country) || other.country == country)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.isTermsAccepted, isTermsAccepted) || other.isTermsAccepted == isTermsAccepted)&&(identical(other.birthDay, birthDay) || other.birthDay == birthDay)&&(identical(other.birthMonth, birthMonth) || other.birthMonth == birthMonth)&&(identical(other.birthYear, birthYear) || other.birthYear == birthYear));
}


@override
int get hashCode => Object.hash(runtimeType,firstName,lastName,email,country,gender,isTermsAccepted,birthDay,birthMonth,birthYear);

@override
String toString() {
  return 'SignupEvent.formFieldChanged(firstName: $firstName, lastName: $lastName, email: $email, country: $country, gender: $gender, isTermsAccepted: $isTermsAccepted, birthDay: $birthDay, birthMonth: $birthMonth, birthYear: $birthYear)';
}


}

/// @nodoc
abstract mixin class _$FormFieldChangedCopyWith<$Res> implements $SignupEventCopyWith<$Res> {
  factory _$FormFieldChangedCopyWith(_FormFieldChanged value, $Res Function(_FormFieldChanged) _then) = __$FormFieldChangedCopyWithImpl;
@useResult
$Res call({
 String? firstName, String? lastName, String? email, String? country, String? gender, bool? isTermsAccepted, int? birthDay, int? birthMonth, int? birthYear
});




}
/// @nodoc
class __$FormFieldChangedCopyWithImpl<$Res>
    implements _$FormFieldChangedCopyWith<$Res> {
  __$FormFieldChangedCopyWithImpl(this._self, this._then);

  final _FormFieldChanged _self;
  final $Res Function(_FormFieldChanged) _then;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? firstName = freezed,Object? lastName = freezed,Object? email = freezed,Object? country = freezed,Object? gender = freezed,Object? isTermsAccepted = freezed,Object? birthDay = freezed,Object? birthMonth = freezed,Object? birthYear = freezed,}) {
  return _then(_FormFieldChanged(
firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,isTermsAccepted: freezed == isTermsAccepted ? _self.isTermsAccepted : isTermsAccepted // ignore: cast_nullable_to_non_nullable
as bool?,birthDay: freezed == birthDay ? _self.birthDay : birthDay // ignore: cast_nullable_to_non_nullable
as int?,birthMonth: freezed == birthMonth ? _self.birthMonth : birthMonth // ignore: cast_nullable_to_non_nullable
as int?,birthYear: freezed == birthYear ? _self.birthYear : birthYear // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class _CheckRestoredAuthToken implements SignupEvent {
  const _CheckRestoredAuthToken();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckRestoredAuthToken);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SignupEvent.checkRestoreAuthToken()';
}


}




/// @nodoc


class _OtpTextFieldChanged implements SignupEvent {
  const _OtpTextFieldChanged();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OtpTextFieldChanged);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SignupEvent.otpTextFieldChanged()';
}


}




/// @nodoc


class _ClearSignupFlow implements SignupEvent {
  const _ClearSignupFlow();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearSignupFlow);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SignupEvent.clearSignupFlow()';
}


}




/// @nodoc


class _ResetFlowStatus implements SignupEvent {
  const _ResetFlowStatus({required this.flowToReset});
  

 final  SignupFlow flowToReset;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetFlowStatusCopyWith<_ResetFlowStatus> get copyWith => __$ResetFlowStatusCopyWithImpl<_ResetFlowStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetFlowStatus&&(identical(other.flowToReset, flowToReset) || other.flowToReset == flowToReset));
}


@override
int get hashCode => Object.hash(runtimeType,flowToReset);

@override
String toString() {
  return 'SignupEvent.resetFlowStatus(flowToReset: $flowToReset)';
}


}

/// @nodoc
abstract mixin class _$ResetFlowStatusCopyWith<$Res> implements $SignupEventCopyWith<$Res> {
  factory _$ResetFlowStatusCopyWith(_ResetFlowStatus value, $Res Function(_ResetFlowStatus) _then) = __$ResetFlowStatusCopyWithImpl;
@useResult
$Res call({
 SignupFlow flowToReset
});




}
/// @nodoc
class __$ResetFlowStatusCopyWithImpl<$Res>
    implements _$ResetFlowStatusCopyWith<$Res> {
  __$ResetFlowStatusCopyWithImpl(this._self, this._then);

  final _ResetFlowStatus _self;
  final $Res Function(_ResetFlowStatus) _then;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? flowToReset = null,}) {
  return _then(_ResetFlowStatus(
flowToReset: null == flowToReset ? _self.flowToReset : flowToReset // ignore: cast_nullable_to_non_nullable
as SignupFlow,
  ));
}


}


/// @nodoc
mixin _$SignupState {

 SignupFlow get currentFlow; String get email;@JsonKey(includeFromJson: false, includeToJson: false) String? get authToken; UserType get userType; String? get gender; String get firstName; String get lastName; int? get birthMonth; int? get birthDay; int? get birthYear; bool? get isTermsAccepted; String? get country; OperationStatus get createAccountStatus; OperationStatus get requestResendOtpStatus; OperationStatus get verifyOtpStatus; OperationStatus get setupAccountStatus; OperationStatus get uploadAvatarStatus; String? get successMessage; String? get verifyOtpError; String? get errorMessage; String? get errorResendOtp;
/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignupStateCopyWith<SignupState> get copyWith => _$SignupStateCopyWithImpl<SignupState>(this as SignupState, _$identity);

  /// Serializes this SignupState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignupState&&(identical(other.currentFlow, currentFlow) || other.currentFlow == currentFlow)&&(identical(other.email, email) || other.email == email)&&(identical(other.authToken, authToken) || other.authToken == authToken)&&(identical(other.userType, userType) || other.userType == userType)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.birthMonth, birthMonth) || other.birthMonth == birthMonth)&&(identical(other.birthDay, birthDay) || other.birthDay == birthDay)&&(identical(other.birthYear, birthYear) || other.birthYear == birthYear)&&(identical(other.isTermsAccepted, isTermsAccepted) || other.isTermsAccepted == isTermsAccepted)&&(identical(other.country, country) || other.country == country)&&(identical(other.createAccountStatus, createAccountStatus) || other.createAccountStatus == createAccountStatus)&&(identical(other.requestResendOtpStatus, requestResendOtpStatus) || other.requestResendOtpStatus == requestResendOtpStatus)&&(identical(other.verifyOtpStatus, verifyOtpStatus) || other.verifyOtpStatus == verifyOtpStatus)&&(identical(other.setupAccountStatus, setupAccountStatus) || other.setupAccountStatus == setupAccountStatus)&&(identical(other.uploadAvatarStatus, uploadAvatarStatus) || other.uploadAvatarStatus == uploadAvatarStatus)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&(identical(other.verifyOtpError, verifyOtpError) || other.verifyOtpError == verifyOtpError)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.errorResendOtp, errorResendOtp) || other.errorResendOtp == errorResendOtp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,currentFlow,email,authToken,userType,gender,firstName,lastName,birthMonth,birthDay,birthYear,isTermsAccepted,country,createAccountStatus,requestResendOtpStatus,verifyOtpStatus,setupAccountStatus,uploadAvatarStatus,successMessage,verifyOtpError,errorMessage,errorResendOtp]);

@override
String toString() {
  return 'SignupState(currentFlow: $currentFlow, email: $email, authToken: $authToken, userType: $userType, gender: $gender, firstName: $firstName, lastName: $lastName, birthMonth: $birthMonth, birthDay: $birthDay, birthYear: $birthYear, isTermsAccepted: $isTermsAccepted, country: $country, createAccountStatus: $createAccountStatus, requestResendOtpStatus: $requestResendOtpStatus, verifyOtpStatus: $verifyOtpStatus, setupAccountStatus: $setupAccountStatus, uploadAvatarStatus: $uploadAvatarStatus, successMessage: $successMessage, verifyOtpError: $verifyOtpError, errorMessage: $errorMessage, errorResendOtp: $errorResendOtp)';
}


}

/// @nodoc
abstract mixin class $SignupStateCopyWith<$Res>  {
  factory $SignupStateCopyWith(SignupState value, $Res Function(SignupState) _then) = _$SignupStateCopyWithImpl;
@useResult
$Res call({
 SignupFlow currentFlow, String email,@JsonKey(includeFromJson: false, includeToJson: false) String? authToken, UserType userType, String? gender, String firstName, String lastName, int? birthMonth, int? birthDay, int? birthYear, bool? isTermsAccepted, String? country, OperationStatus createAccountStatus, OperationStatus requestResendOtpStatus, OperationStatus verifyOtpStatus, OperationStatus setupAccountStatus, OperationStatus uploadAvatarStatus, String? successMessage, String? verifyOtpError, String? errorMessage, String? errorResendOtp
});




}
/// @nodoc
class _$SignupStateCopyWithImpl<$Res>
    implements $SignupStateCopyWith<$Res> {
  _$SignupStateCopyWithImpl(this._self, this._then);

  final SignupState _self;
  final $Res Function(SignupState) _then;

/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentFlow = null,Object? email = null,Object? authToken = freezed,Object? userType = null,Object? gender = freezed,Object? firstName = null,Object? lastName = null,Object? birthMonth = freezed,Object? birthDay = freezed,Object? birthYear = freezed,Object? isTermsAccepted = freezed,Object? country = freezed,Object? createAccountStatus = null,Object? requestResendOtpStatus = null,Object? verifyOtpStatus = null,Object? setupAccountStatus = null,Object? uploadAvatarStatus = null,Object? successMessage = freezed,Object? verifyOtpError = freezed,Object? errorMessage = freezed,Object? errorResendOtp = freezed,}) {
  return _then(_self.copyWith(
currentFlow: null == currentFlow ? _self.currentFlow : currentFlow // ignore: cast_nullable_to_non_nullable
as SignupFlow,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,authToken: freezed == authToken ? _self.authToken : authToken // ignore: cast_nullable_to_non_nullable
as String?,userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,birthMonth: freezed == birthMonth ? _self.birthMonth : birthMonth // ignore: cast_nullable_to_non_nullable
as int?,birthDay: freezed == birthDay ? _self.birthDay : birthDay // ignore: cast_nullable_to_non_nullable
as int?,birthYear: freezed == birthYear ? _self.birthYear : birthYear // ignore: cast_nullable_to_non_nullable
as int?,isTermsAccepted: freezed == isTermsAccepted ? _self.isTermsAccepted : isTermsAccepted // ignore: cast_nullable_to_non_nullable
as bool?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,createAccountStatus: null == createAccountStatus ? _self.createAccountStatus : createAccountStatus // ignore: cast_nullable_to_non_nullable
as OperationStatus,requestResendOtpStatus: null == requestResendOtpStatus ? _self.requestResendOtpStatus : requestResendOtpStatus // ignore: cast_nullable_to_non_nullable
as OperationStatus,verifyOtpStatus: null == verifyOtpStatus ? _self.verifyOtpStatus : verifyOtpStatus // ignore: cast_nullable_to_non_nullable
as OperationStatus,setupAccountStatus: null == setupAccountStatus ? _self.setupAccountStatus : setupAccountStatus // ignore: cast_nullable_to_non_nullable
as OperationStatus,uploadAvatarStatus: null == uploadAvatarStatus ? _self.uploadAvatarStatus : uploadAvatarStatus // ignore: cast_nullable_to_non_nullable
as OperationStatus,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,verifyOtpError: freezed == verifyOtpError ? _self.verifyOtpError : verifyOtpError // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,errorResendOtp: freezed == errorResendOtp ? _self.errorResendOtp : errorResendOtp // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SignupState].
extension SignupStatePatterns on SignupState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignupState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignupState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignupState value)  $default,){
final _that = this;
switch (_that) {
case _SignupState():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignupState value)?  $default,){
final _that = this;
switch (_that) {
case _SignupState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SignupFlow currentFlow,  String email, @JsonKey(includeFromJson: false, includeToJson: false)  String? authToken,  UserType userType,  String? gender,  String firstName,  String lastName,  int? birthMonth,  int? birthDay,  int? birthYear,  bool? isTermsAccepted,  String? country,  OperationStatus createAccountStatus,  OperationStatus requestResendOtpStatus,  OperationStatus verifyOtpStatus,  OperationStatus setupAccountStatus,  OperationStatus uploadAvatarStatus,  String? successMessage,  String? verifyOtpError,  String? errorMessage,  String? errorResendOtp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignupState() when $default != null:
return $default(_that.currentFlow,_that.email,_that.authToken,_that.userType,_that.gender,_that.firstName,_that.lastName,_that.birthMonth,_that.birthDay,_that.birthYear,_that.isTermsAccepted,_that.country,_that.createAccountStatus,_that.requestResendOtpStatus,_that.verifyOtpStatus,_that.setupAccountStatus,_that.uploadAvatarStatus,_that.successMessage,_that.verifyOtpError,_that.errorMessage,_that.errorResendOtp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SignupFlow currentFlow,  String email, @JsonKey(includeFromJson: false, includeToJson: false)  String? authToken,  UserType userType,  String? gender,  String firstName,  String lastName,  int? birthMonth,  int? birthDay,  int? birthYear,  bool? isTermsAccepted,  String? country,  OperationStatus createAccountStatus,  OperationStatus requestResendOtpStatus,  OperationStatus verifyOtpStatus,  OperationStatus setupAccountStatus,  OperationStatus uploadAvatarStatus,  String? successMessage,  String? verifyOtpError,  String? errorMessage,  String? errorResendOtp)  $default,) {final _that = this;
switch (_that) {
case _SignupState():
return $default(_that.currentFlow,_that.email,_that.authToken,_that.userType,_that.gender,_that.firstName,_that.lastName,_that.birthMonth,_that.birthDay,_that.birthYear,_that.isTermsAccepted,_that.country,_that.createAccountStatus,_that.requestResendOtpStatus,_that.verifyOtpStatus,_that.setupAccountStatus,_that.uploadAvatarStatus,_that.successMessage,_that.verifyOtpError,_that.errorMessage,_that.errorResendOtp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SignupFlow currentFlow,  String email, @JsonKey(includeFromJson: false, includeToJson: false)  String? authToken,  UserType userType,  String? gender,  String firstName,  String lastName,  int? birthMonth,  int? birthDay,  int? birthYear,  bool? isTermsAccepted,  String? country,  OperationStatus createAccountStatus,  OperationStatus requestResendOtpStatus,  OperationStatus verifyOtpStatus,  OperationStatus setupAccountStatus,  OperationStatus uploadAvatarStatus,  String? successMessage,  String? verifyOtpError,  String? errorMessage,  String? errorResendOtp)?  $default,) {final _that = this;
switch (_that) {
case _SignupState() when $default != null:
return $default(_that.currentFlow,_that.email,_that.authToken,_that.userType,_that.gender,_that.firstName,_that.lastName,_that.birthMonth,_that.birthDay,_that.birthYear,_that.isTermsAccepted,_that.country,_that.createAccountStatus,_that.requestResendOtpStatus,_that.verifyOtpStatus,_that.setupAccountStatus,_that.uploadAvatarStatus,_that.successMessage,_that.verifyOtpError,_that.errorMessage,_that.errorResendOtp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SignupState implements SignupState {
  const _SignupState({this.currentFlow = SignupFlow.createAccount, this.email = "", @JsonKey(includeFromJson: false, includeToJson: false) this.authToken, this.userType = UserType.student, this.gender, this.firstName = "", this.lastName = "", this.birthMonth, this.birthDay, this.birthYear, this.isTermsAccepted, this.country, this.createAccountStatus = OperationStatus.initial, this.requestResendOtpStatus = OperationStatus.initial, this.verifyOtpStatus = OperationStatus.initial, this.setupAccountStatus = OperationStatus.initial, this.uploadAvatarStatus = OperationStatus.initial, this.successMessage, this.verifyOtpError, this.errorMessage, this.errorResendOtp});
  factory _SignupState.fromJson(Map<String, dynamic> json) => _$SignupStateFromJson(json);

@override@JsonKey() final  SignupFlow currentFlow;
@override@JsonKey() final  String email;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  String? authToken;
@override@JsonKey() final  UserType userType;
@override final  String? gender;
@override@JsonKey() final  String firstName;
@override@JsonKey() final  String lastName;
@override final  int? birthMonth;
@override final  int? birthDay;
@override final  int? birthYear;
@override final  bool? isTermsAccepted;
@override final  String? country;
@override@JsonKey() final  OperationStatus createAccountStatus;
@override@JsonKey() final  OperationStatus requestResendOtpStatus;
@override@JsonKey() final  OperationStatus verifyOtpStatus;
@override@JsonKey() final  OperationStatus setupAccountStatus;
@override@JsonKey() final  OperationStatus uploadAvatarStatus;
@override final  String? successMessage;
@override final  String? verifyOtpError;
@override final  String? errorMessage;
@override final  String? errorResendOtp;

/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignupStateCopyWith<_SignupState> get copyWith => __$SignupStateCopyWithImpl<_SignupState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignupStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignupState&&(identical(other.currentFlow, currentFlow) || other.currentFlow == currentFlow)&&(identical(other.email, email) || other.email == email)&&(identical(other.authToken, authToken) || other.authToken == authToken)&&(identical(other.userType, userType) || other.userType == userType)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.birthMonth, birthMonth) || other.birthMonth == birthMonth)&&(identical(other.birthDay, birthDay) || other.birthDay == birthDay)&&(identical(other.birthYear, birthYear) || other.birthYear == birthYear)&&(identical(other.isTermsAccepted, isTermsAccepted) || other.isTermsAccepted == isTermsAccepted)&&(identical(other.country, country) || other.country == country)&&(identical(other.createAccountStatus, createAccountStatus) || other.createAccountStatus == createAccountStatus)&&(identical(other.requestResendOtpStatus, requestResendOtpStatus) || other.requestResendOtpStatus == requestResendOtpStatus)&&(identical(other.verifyOtpStatus, verifyOtpStatus) || other.verifyOtpStatus == verifyOtpStatus)&&(identical(other.setupAccountStatus, setupAccountStatus) || other.setupAccountStatus == setupAccountStatus)&&(identical(other.uploadAvatarStatus, uploadAvatarStatus) || other.uploadAvatarStatus == uploadAvatarStatus)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&(identical(other.verifyOtpError, verifyOtpError) || other.verifyOtpError == verifyOtpError)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.errorResendOtp, errorResendOtp) || other.errorResendOtp == errorResendOtp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,currentFlow,email,authToken,userType,gender,firstName,lastName,birthMonth,birthDay,birthYear,isTermsAccepted,country,createAccountStatus,requestResendOtpStatus,verifyOtpStatus,setupAccountStatus,uploadAvatarStatus,successMessage,verifyOtpError,errorMessage,errorResendOtp]);

@override
String toString() {
  return 'SignupState(currentFlow: $currentFlow, email: $email, authToken: $authToken, userType: $userType, gender: $gender, firstName: $firstName, lastName: $lastName, birthMonth: $birthMonth, birthDay: $birthDay, birthYear: $birthYear, isTermsAccepted: $isTermsAccepted, country: $country, createAccountStatus: $createAccountStatus, requestResendOtpStatus: $requestResendOtpStatus, verifyOtpStatus: $verifyOtpStatus, setupAccountStatus: $setupAccountStatus, uploadAvatarStatus: $uploadAvatarStatus, successMessage: $successMessage, verifyOtpError: $verifyOtpError, errorMessage: $errorMessage, errorResendOtp: $errorResendOtp)';
}


}

/// @nodoc
abstract mixin class _$SignupStateCopyWith<$Res> implements $SignupStateCopyWith<$Res> {
  factory _$SignupStateCopyWith(_SignupState value, $Res Function(_SignupState) _then) = __$SignupStateCopyWithImpl;
@override @useResult
$Res call({
 SignupFlow currentFlow, String email,@JsonKey(includeFromJson: false, includeToJson: false) String? authToken, UserType userType, String? gender, String firstName, String lastName, int? birthMonth, int? birthDay, int? birthYear, bool? isTermsAccepted, String? country, OperationStatus createAccountStatus, OperationStatus requestResendOtpStatus, OperationStatus verifyOtpStatus, OperationStatus setupAccountStatus, OperationStatus uploadAvatarStatus, String? successMessage, String? verifyOtpError, String? errorMessage, String? errorResendOtp
});




}
/// @nodoc
class __$SignupStateCopyWithImpl<$Res>
    implements _$SignupStateCopyWith<$Res> {
  __$SignupStateCopyWithImpl(this._self, this._then);

  final _SignupState _self;
  final $Res Function(_SignupState) _then;

/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentFlow = null,Object? email = null,Object? authToken = freezed,Object? userType = null,Object? gender = freezed,Object? firstName = null,Object? lastName = null,Object? birthMonth = freezed,Object? birthDay = freezed,Object? birthYear = freezed,Object? isTermsAccepted = freezed,Object? country = freezed,Object? createAccountStatus = null,Object? requestResendOtpStatus = null,Object? verifyOtpStatus = null,Object? setupAccountStatus = null,Object? uploadAvatarStatus = null,Object? successMessage = freezed,Object? verifyOtpError = freezed,Object? errorMessage = freezed,Object? errorResendOtp = freezed,}) {
  return _then(_SignupState(
currentFlow: null == currentFlow ? _self.currentFlow : currentFlow // ignore: cast_nullable_to_non_nullable
as SignupFlow,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,authToken: freezed == authToken ? _self.authToken : authToken // ignore: cast_nullable_to_non_nullable
as String?,userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,birthMonth: freezed == birthMonth ? _self.birthMonth : birthMonth // ignore: cast_nullable_to_non_nullable
as int?,birthDay: freezed == birthDay ? _self.birthDay : birthDay // ignore: cast_nullable_to_non_nullable
as int?,birthYear: freezed == birthYear ? _self.birthYear : birthYear // ignore: cast_nullable_to_non_nullable
as int?,isTermsAccepted: freezed == isTermsAccepted ? _self.isTermsAccepted : isTermsAccepted // ignore: cast_nullable_to_non_nullable
as bool?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,createAccountStatus: null == createAccountStatus ? _self.createAccountStatus : createAccountStatus // ignore: cast_nullable_to_non_nullable
as OperationStatus,requestResendOtpStatus: null == requestResendOtpStatus ? _self.requestResendOtpStatus : requestResendOtpStatus // ignore: cast_nullable_to_non_nullable
as OperationStatus,verifyOtpStatus: null == verifyOtpStatus ? _self.verifyOtpStatus : verifyOtpStatus // ignore: cast_nullable_to_non_nullable
as OperationStatus,setupAccountStatus: null == setupAccountStatus ? _self.setupAccountStatus : setupAccountStatus // ignore: cast_nullable_to_non_nullable
as OperationStatus,uploadAvatarStatus: null == uploadAvatarStatus ? _self.uploadAvatarStatus : uploadAvatarStatus // ignore: cast_nullable_to_non_nullable
as OperationStatus,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,verifyOtpError: freezed == verifyOtpError ? _self.verifyOtpError : verifyOtpError // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,errorResendOtp: freezed == errorResendOtp ? _self.errorResendOtp : errorResendOtp // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
