// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The secret info when type is keyVaultSecretUri. It's for scenario that user provides a secret stored in user's keyvault and source is Web App, Spring Cloud or Container App.
class const KeyVaultSecretUriSecretInfoResponse({
  /// The secret type.
  /// Expected value is 'keyVaultSecretUri'.
  required final pulumi.Input<String> secretType,

  /// URI to the keyvault secret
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
