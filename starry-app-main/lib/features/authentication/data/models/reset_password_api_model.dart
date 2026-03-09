class ResetPasswordApiModel {
  ResetPasswordApiModel({required this.email, required this.redirectUrl});

  final String email;
  final String redirectUrl;

  Map<String, dynamic> toJson() {
    return {"email": email, "redirectUrl": redirectUrl};
  }
}

class ConfirmResetPasswordApiModel {
  ConfirmResetPasswordApiModel(
    this.newPassword, {
    required this.email,
    required this.token,
  });

  final String email;
  final String token;
  final String newPassword;

  Map<String, dynamic> toJson() {
    return {"email": email, "token": token, "newPassword": newPassword};
  }
}
