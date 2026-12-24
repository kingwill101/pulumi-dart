// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessShortLivedCertificatesResult({
  /// The Application Audience (AUD) tag. Identifies the application associated with the CA.
  required final pulumi.Input<String> aud,

  /// The ID of the CA.
  required final pulumi.Input<String> id,

  /// The public key to add to your SSH server configuration.
  required final pulumi.Input<String> publicKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'aud': aud, 'id': id, 'publicKey': publicKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aud: pulumi.decodeInput(map['aud'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      publicKey: pulumi.decodeInput(map['publicKey'], pulumi.decodeString),
    );
  }
}
