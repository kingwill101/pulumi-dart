// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the asset endpoint profile status error properties.
class const AssetEndpointProfileStatusErrorResponse({
  /// Error code for classification of errors (ex: 400, 404, 500, etc.).
  required final pulumi.Input<int> code,

  /// Human readable helpful error message to provide additional context for error (ex: “targetAddress 'foo' is not a valid url”).
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code, 'message': message};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeInt),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
