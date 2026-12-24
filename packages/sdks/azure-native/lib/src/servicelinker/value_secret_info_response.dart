// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The secret info when type is rawValue. It's for scenarios that user input the secret.
class const ValueSecretInfoResponse({
  /// The secret type.
  /// Expected value is 'rawValue'.
  required final pulumi.Input<String> secretType,

  /// The actual value of the secret.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secretType': secretType, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretType: pulumi.decodeInput(map['secretType'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
