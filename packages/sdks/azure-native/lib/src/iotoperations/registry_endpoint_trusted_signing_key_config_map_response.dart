// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for RegistryEndpoint trust provided through a configmap.
class const RegistryEndpointTrustedSigningKeyConfigMapResponse({
  /// The name of the configmap.
  required final pulumi.Input<String> configMapRef,

  /// RegistryEndpointTrustedSigningKeyType values
  /// Expected value is 'ConfigMap'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'configMapRef': configMapRef, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configMapRef: pulumi.decodeInput(
        map['configMapRef'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
