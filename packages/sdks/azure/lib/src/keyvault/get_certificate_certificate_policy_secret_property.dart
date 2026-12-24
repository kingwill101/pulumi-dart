// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCertificateCertificatePolicySecretProperty({
  /// The Content-Type of the Certificate, for example `application/x-pkcs12` for a PFX or `application/x-pem-file` for a PEM.
  required final pulumi.Input<String> contentType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'contentType': contentType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
    );
  }
}
