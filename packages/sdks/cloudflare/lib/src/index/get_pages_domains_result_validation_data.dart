// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPagesDomainsResultValidationData({
  required final pulumi.Input<String> errorMessage,

  /// Available values: "http", "txt".
  required final pulumi.Input<String> method,

  /// Available values: "initializing", "pending", "active", "deactivated", "error".
  required final pulumi.Input<String> status,
  required final pulumi.Input<String> txtName,
  required final pulumi.Input<String> txtValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorMessage': errorMessage,
      'method': method,
      'status': status,
      'txtName': txtName,
      'txtValue': txtValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      txtName: pulumi.decodeInput(map['txtName'], pulumi.decodeString),
      txtValue: pulumi.decodeInput(map['txtValue'], pulumi.decodeString),
    );
  }
}
