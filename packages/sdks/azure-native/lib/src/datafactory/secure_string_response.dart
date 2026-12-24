// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure Data Factory secure string definition. The string value will be masked with asterisks '*' during Get or List API calls.
class const SecureStringResponse({
  /// Type of the secret.
  /// Expected value is 'SecureString'.
  required final pulumi.Input<String> type,

  /// Value of secure string.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
