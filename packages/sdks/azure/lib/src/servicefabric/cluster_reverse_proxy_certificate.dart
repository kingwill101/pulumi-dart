// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterReverseProxyCertificate({
  /// The Thumbprint of the Certificate.
  required final pulumi.Input<String> thumbprint,

  /// The Secondary Thumbprint of the Certificate.
  final pulumi.Input<String?>? thumbprintSecondary,

  /// The X509 Store where the Certificate Exists, such as `My`.
  required final pulumi.Input<String> x509StoreName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'thumbprint': thumbprint,
      'thumbprintSecondary': ?thumbprintSecondary,
      'x509StoreName': x509StoreName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
      thumbprintSecondary: pulumi.decodeOptionalInput(
        map['thumbprintSecondary'],
        pulumi.decodeString,
      ),
      x509StoreName: pulumi.decodeInput(
        map['x509StoreName'],
        pulumi.decodeString,
      ),
    );
  }
}
