// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties from the Kubernetes data controller
class const OnPremisePropertyResponse({
  /// A globally unique ID identifying the associated Kubernetes cluster
  required final pulumi.Input<String> id,

  /// Certificate that contains the Kubernetes cluster public key used to verify signing
  required final pulumi.Input<String> publicSigningKey,

  /// Unique thumbprint returned to customer to verify the certificate being uploaded
  final pulumi.Input<String?>? signingCertificateThumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'publicSigningKey': publicSigningKey,
      'signingCertificateThumbprint': ?signingCertificateThumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      publicSigningKey: pulumi.decodeInput(
        map['publicSigningKey'],
        pulumi.decodeString,
      ),
      signingCertificateThumbprint: pulumi.decodeOptionalInput(
        map['signingCertificateThumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
