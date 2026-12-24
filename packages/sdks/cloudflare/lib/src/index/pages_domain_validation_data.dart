// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PagesDomainValidationData({
  final pulumi.Input<String?>? errorMessage,

  /// Available values: "http", "txt".
  final pulumi.Input<String?>? method,

  /// Available values: "initializing", "pending", "active", "deactivated", "error".
  final pulumi.Input<String?>? status,
  final pulumi.Input<String?>? txtName,
  final pulumi.Input<String?>? txtValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorMessage': ?errorMessage,
      'method': ?method,
      'status': ?status,
      'txtName': ?txtName,
      'txtValue': ?txtValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      txtName: pulumi.decodeOptionalInput(map['txtName'], pulumi.decodeString),
      txtValue: pulumi.decodeOptionalInput(
        map['txtValue'],
        pulumi.decodeString,
      ),
    );
  }
}
