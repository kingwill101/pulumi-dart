// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The x509 certificate for authentication mode Certificate.
class const X509CredentialsResponse({
  /// The name of the secret containing the certificate and private key (e.g. stored as .der/.pem or .der/.pfx).
  required final pulumi.Input<String> certificateSecretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'certificateSecretName': certificateSecretName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateSecretName: pulumi.decodeInput(
        map['certificateSecretName'],
        pulumi.decodeString,
      ),
    );
  }
}
