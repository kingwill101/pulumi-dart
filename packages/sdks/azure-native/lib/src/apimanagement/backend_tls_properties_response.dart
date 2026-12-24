// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties controlling TLS Certificate Validation.
class BackendTlsPropertiesResponse {
  /// Flag indicating whether SSL certificate chain validation should be done when using self-signed certificates for this backend host.
  final pulumi.Input<bool?>? validateCertificateChain;

  /// Flag indicating whether SSL certificate name validation should be done when using self-signed certificates for this backend host.
  final pulumi.Input<bool?>? validateCertificateName;

  /// Creates a new [BackendTlsPropertiesResponse].
  /// [validateCertificateChain] Flag indicating whether SSL certificate chain validation should be done when using self-signed certificates for this backend host.
  /// [validateCertificateName] Flag indicating whether SSL certificate name validation should be done when using self-signed certificates for this backend host.
  new({
    pulumi.Input<bool?>? validateCertificateChain,
    pulumi.Input<bool?>? validateCertificateName,
  }) : validateCertificateChain =
           validateCertificateChain ?? pulumi.Input.fromValue(true),
       validateCertificateName =
           validateCertificateName ?? pulumi.Input.fromValue(true);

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
