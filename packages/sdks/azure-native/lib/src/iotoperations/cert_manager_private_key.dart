// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cert Manager private key properties
class const CertManagerPrivateKey({
  /// algorithm for private key.
  required final pulumi.Input<dynamic> algorithm,

  /// cert-manager private key rotationPolicy.
  required final pulumi.Input<dynamic> rotationPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'rotationPolicy': rotationPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], (value) => value),
      rotationPolicy: pulumi.decodeInput(
        map['rotationPolicy'],
        (value) => value,
      ),
    );
  }
}
