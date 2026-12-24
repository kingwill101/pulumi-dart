// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cert Manager private key properties
class const CertManagerPrivateKeyResponse({
  /// algorithm for private key.
  required final pulumi.Input<String> algorithm,

  /// cert-manager private key rotationPolicy.
  required final pulumi.Input<String> rotationPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'rotationPolicy': rotationPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeString),
      rotationPolicy: pulumi.decodeInput(
        map['rotationPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
