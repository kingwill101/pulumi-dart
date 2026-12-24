// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackendTls({
  /// Flag indicating whether SSL certificate chain validation should be done when using self-signed certificates for the backend host.
  final pulumi.Input<bool?>? validateCertificateChain,

  /// Flag indicating whether SSL certificate name validation should be done when using self-signed certificates for the backend host.
  final pulumi.Input<bool?>? validateCertificateName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'validateCertificateChain': ?validateCertificateChain,
      'validateCertificateName': ?validateCertificateName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      validateCertificateChain: pulumi.decodeOptionalInput(
        map['validateCertificateChain'],
        pulumi.decodeBool,
      ),
      validateCertificateName: pulumi.decodeOptionalInput(
        map['validateCertificateName'],
        pulumi.decodeBool,
      ),
    );
  }
}
