// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an Elliptic Curve key that may be used in a Certificate issued from a CaPool.
class const EcKeyTypeResponse({
  /// Optional. A signature algorithm that must be used. If this is omitted, any EC-based signature algorithm will be allowed.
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
