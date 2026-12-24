// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for RegistryEndpoint trust provided through a secret.
class const RegistryEndpointTrustedSigningKeySecretResponse({
  /// The name of the secret.
  required final pulumi.Input<String> secretRef,

  /// RegistryEndpointTrustedSigningKeyType values
  /// Expected value is 'Secret'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secretRef': secretRef, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretRef: pulumi.decodeInput(map['secretRef'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
