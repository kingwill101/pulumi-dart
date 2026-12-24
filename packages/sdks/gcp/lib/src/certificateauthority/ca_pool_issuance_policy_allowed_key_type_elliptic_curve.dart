// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CaPoolIssuancePolicyAllowedKeyTypeEllipticCurve({
  /// The algorithm used.
  /// Possible values are: `ECDSA_P256`, `ECDSA_P384`, `EDDSA_25519`.
  required final pulumi.Input<String> signatureAlgorithm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'signatureAlgorithm': signatureAlgorithm};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      signatureAlgorithm: pulumi.decodeInput(
        map['signatureAlgorithm'],
        pulumi.decodeString,
      ),
    );
  }
}
