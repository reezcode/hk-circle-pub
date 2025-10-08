class VerifyDocumentResponse {
  final bool? success;
  final String? message;
  final dynamic data;

  const VerifyDocumentResponse({
    this.success,
    this.message,
    this.data,
  });

  factory VerifyDocumentResponse.fromJson(Map<String, dynamic> json) {
    return VerifyDocumentResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data,
    };
  }
}
