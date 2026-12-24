// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This message describes a subordinate CA's issuer certificate chain. This wrapper exists for compatibility reasons.
class const SubordinateConfigChainResponse({
  /// Expected to be in leaf-to-root order according to RFC 5246.
  required final pulumi.Input<List<String>> pemCertificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pemCertificates': pemCertificates};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pemCertificates: pulumi.decodeInput(
        map['pemCertificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
