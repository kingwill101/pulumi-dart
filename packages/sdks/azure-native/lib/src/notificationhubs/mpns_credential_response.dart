// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of a NotificationHub MpnsCredential.
class const MpnsCredentialResponse({
  /// Gets or sets the certificate key for this credential.
  required final pulumi.Input<String> certificateKey,

  /// Gets or sets the MPNS certificate.
  required final pulumi.Input<String> mpnsCertificate,

  /// Gets or sets the MPNS certificate Thumbprint
  required final pulumi.Input<String> thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateKey': certificateKey,
      'mpnsCertificate': mpnsCertificate,
      'thumbprint': thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateKey: pulumi.decodeInput(
        map['certificateKey'],
        pulumi.decodeString,
      ),
      mpnsCertificate: pulumi.decodeInput(
        map['mpnsCertificate'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
    );
  }
}
