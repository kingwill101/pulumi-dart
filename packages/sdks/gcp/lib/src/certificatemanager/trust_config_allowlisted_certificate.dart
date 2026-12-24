// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrustConfigAllowlistedCertificate({
  /// PEM certificate that is allowlisted. The certificate can be up to 5k bytes, and must be a parseable X.509 certificate.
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
