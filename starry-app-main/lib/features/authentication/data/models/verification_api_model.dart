class VerificationApiModel {
  VerificationApiModel({required this.email, required this.code});
  final String email;
  final String code;

  Map<String, dynamic> toJson() {
    return {"email": email, "code": code};
  }
}

class VerificationApiModelResponse {
  VerificationApiModelResponse({required this.token});

  final String token;

  factory VerificationApiModelResponse.fromJson(Map<String, dynamic> json) {
    return VerificationApiModelResponse(token: json['token']);
  }
}
