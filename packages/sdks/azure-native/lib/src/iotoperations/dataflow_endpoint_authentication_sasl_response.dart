// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DataflowEndpoint Authentication Sasl properties
class const DataflowEndpointAuthenticationSaslResponse({
  /// Type of SASL authentication. Can be PLAIN, SCRAM-SHA-256, or SCRAM-SHA-512.
  required final pulumi.Input<String> saslType,

  /// Token secret name.
  required final pulumi.Input<String> secretRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'saslType': saslType, 'secretRef': secretRef};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      saslType: pulumi.decodeInput(map['saslType'], pulumi.decodeString),
      secretRef: pulumi.decodeInput(map['secretRef'], pulumi.decodeString),
    );
  }
}
