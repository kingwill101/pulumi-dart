// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_authority_certificate_authority_configuration_subject.dart';

class const CertificateAuthorityCertificateAuthorityConfiguration({
  /// Type of the public key algorithm and size, in bits, of the key pair that your key pair creates when it issues a certificate. Valid values can be found in the [ACM PCA Documentation](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CertificateAuthorityConfiguration.html).
  required final pulumi.Input<String> keyAlgorithm,

  /// Name of the algorithm your private CA uses to sign certificate requests. Valid values can be found in the [ACM PCA Documentation](https://docs.aws.amazon.com/privateca/latest/APIReference/API_CertificateAuthorityConfiguration.html).
  required final pulumi.Input<String> signingAlgorithm,

  /// Nested argument that contains X.500 distinguished name information. At least one nested attribute must be specified.
  required final pulumi.Input<
    CertificateAuthorityCertificateAuthorityConfigurationSubject
  >
  subject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyAlgorithm': keyAlgorithm,
      'signingAlgorithm': signingAlgorithm,
      'subject':
          pulumi.Input.mapInputValue<
            CertificateAuthorityCertificateAuthorityConfigurationSubject,
            Map<String, dynamic>
          >(subject, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyAlgorithm: pulumi.decodeInput(
        map['keyAlgorithm'],
        pulumi.decodeString,
      ),
      signingAlgorithm: pulumi.decodeInput(
        map['signingAlgorithm'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeObjectInput(
        map['subject'],
        CertificateAuthorityCertificateAuthorityConfigurationSubject.fromMap,
      ),
    );
  }
}
