// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Certificate resources.
class const CertificateState({
  /// Boolean flag to indicate if the certificate should be active
  final pulumi.Input<bool?>? active,

  /// The ARN of the created certificate.
  final pulumi.Input<String?>? arn,

  /// The certificate ID of the CA certificate used to sign the certificate.
  final pulumi.Input<String?>? caCertificateId,

  /// The CA certificate for the certificate to be registered. If this is set, the CA needs to be registered with AWS IoT beforehand.
  final pulumi.Input<String?>? caPem,

  /// The certificate to be registered. If `caPem` is unspecified, review
  /// [RegisterCertificateWithoutCA](https://docs.aws.amazon.com/iot/latest/apireference/API_RegisterCertificateWithoutCA.html).
  /// If `caPem` is specified, review
  /// [RegisterCertificate](https://docs.aws.amazon.com/iot/latest/apireference/API_RegisterCertificate.html)
  /// for more information on registering a certificate.
  final pulumi.Input<String?>? certificatePem,

  /// The certificate signing request. Review
  /// [CreateCertificateFromCsr](https://docs.aws.amazon.com/iot/latest/apireference/API_CreateCertificateFromCsr.html)
  /// for more information on generating a certificate from a certificate signing request (CSR).
  /// If none is specified both the certificate and keys will be generated, review [CreateKeysAndCertificate](https://docs.aws.amazon.com/iot/latest/apireference/API_CreateKeysAndCertificate.html)
  /// for more information on generating keys and a certificate.
  final pulumi.Input<String?>? csr,

  /// When neither CSR nor certificate is provided, the private key.
  final pulumi.Input<String?>? privateKey,

  /// When neither CSR nor certificate is provided, the public key.
  final pulumi.Input<String?>? publicKey,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'arn': ?arn,
      'caCertificateId': ?caCertificateId,
      'caPem': ?caPem,
      'certificatePem': ?certificatePem,
      'csr': ?csr,
      'privateKey': ?privateKey,
      'publicKey': ?publicKey,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      caCertificateId: pulumi.decodeOptionalInput(
        map['caCertificateId'],
        pulumi.decodeString,
      ),
      caPem: pulumi.decodeOptionalInput(map['caPem'], pulumi.decodeString),
      certificatePem: pulumi.decodeOptionalInput(
        map['certificatePem'],
        pulumi.decodeString,
      ),
      csr: pulumi.decodeOptionalInput(map['csr'], pulumi.decodeString),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      publicKey: pulumi.decodeOptionalInput(
        map['publicKey'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
