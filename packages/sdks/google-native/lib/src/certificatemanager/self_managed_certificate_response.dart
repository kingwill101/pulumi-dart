// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Certificate data for a SelfManaged Certificate. SelfManaged Certificates are uploaded by the user. Updating such certificates before they expire remains the user's responsibility.
class const SelfManagedCertificateResponse({
  /// Input only. The PEM-encoded certificate chain. Leaf certificate comes first, followed by intermediate ones if any.
  required final pulumi.Input<String> pemCertificate,

  /// Input only. The PEM-encoded private key of the leaf certificate.
  required final pulumi.Input<String> pemPrivateKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pemCertificate': pemCertificate,
      'pemPrivateKey': pemPrivateKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pemCertificate: pulumi.decodeInput(
        map['pemCertificate'],
        pulumi.decodeString,
      ),
      pemPrivateKey: pulumi.decodeInput(
        map['pemPrivateKey'],
        pulumi.decodeString,
      ),
    );
  }
}
