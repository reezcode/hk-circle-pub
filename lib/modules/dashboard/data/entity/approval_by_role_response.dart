import 'package:freezed_annotation/freezed_annotation.dart';

part 'approval_by_role_response.freezed.dart';
part 'approval_by_role_response.g.dart';

@freezed
class ApprovalByRoleResponse with _$ApprovalByRoleResponse {
  const factory ApprovalByRoleResponse({
    @JsonKey(name: "data") List<Datum>? data,
    @JsonKey(name: "success") bool? success,
  }) = _ApprovalByRoleResponse;

  factory ApprovalByRoleResponse.fromJson(Map<String, dynamic> json) =>
      _$ApprovalByRoleResponseFromJson(json);
}

@freezed
class Datum with _$Datum {
  const factory Datum({
    @JsonKey(name: "nama") String? nama,
    @JsonKey(name: "total") int? total,
  }) = _Datum;

  factory Datum.fromJson(Map<String, dynamic> json) => _$DatumFromJson(json);
}
