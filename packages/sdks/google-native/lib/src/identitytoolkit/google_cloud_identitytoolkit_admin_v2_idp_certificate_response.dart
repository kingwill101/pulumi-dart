// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The IDP's certificate data to verify the signature in the SAMLResponse issued by the IDP.
class const GoogleCloudIdentitytoolkitAdminV2IdpCertificateResponse({
  /// The x509 certificate
  required final pulumi.Input<String> x509Certificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'x509Certificate': x509Certificate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      x509Certificate: pulumi.decodeInput(
        map['x509Certificate'],
        pulumi.decodeString,
      ),
    );
  }
}
