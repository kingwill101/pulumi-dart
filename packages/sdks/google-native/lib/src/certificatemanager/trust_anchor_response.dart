// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a trust anchor.
class const TrustAnchorResponse({
  /// PEM root certificate of the PKI used for validation. Each certificate provided in PEM format may occupy up to 5kB.
  required final pulumi.Input<String> pemCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pemCertificate': pemCertificate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pemCertificate: pulumi.decodeInput(
        map['pemCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
