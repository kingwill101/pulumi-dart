// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OperationErrorErrorsItemResponseDeploymentmanagerV2beta({
  /// The error type identifier for this error.
  required final pulumi.Input<String> code,

  /// Indicates the field in the request that caused the error. This property is optional.
  required final pulumi.Input<String> location,

  /// An optional, human-readable error message.
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'location': location,
      'message': message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
