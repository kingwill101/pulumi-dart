// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes values that are relevant in a CA certificate.
class const CaOptionsResponse({
  /// Optional. Refers to the "CA" X.509 extension, which is a boolean value. When this value is missing, the extension will be omitted from the CA certificate.
  required final pulumi.Input<bool> isCa,

  /// Optional. Refers to the path length restriction X.509 extension. For a CA certificate, this value describes the depth of subordinate CA certificates that are allowed. If this value is less than 0, the request will fail. If this value is missing, the max path length will be omitted from the CA certificate.
  required final pulumi.Input<int> maxIssuerPathLength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isCa': isCa,
      'maxIssuerPathLength': maxIssuerPathLength,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isCa: pulumi.decodeInput(map['isCa'], pulumi.decodeBool),
      maxIssuerPathLength: pulumi.decodeInput(
        map['maxIssuerPathLength'],
        pulumi.decodeInt,
      ),
    );
  }
}
