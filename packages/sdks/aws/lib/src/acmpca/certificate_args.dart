// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_validity.dart';

/// {@template pulumi_acmpca_certificate_certificate_args_doc}
/// The set of arguments for Certificate.
/// {@endtemplate}
/// {@macro pulumi_acmpca_certificate_certificate_args_doc}
class const CertificateArgs({
  /// Specifies X.509 certificate information to be included in the issued certificate. To use with API Passthrough templates
  final pulumi.Input<String?>? apiPassthrough,

  /// ARN of the certificate authority.
  required final pulumi.Input<String> certificateAuthorityArn,

  /// Certificate Signing Request in PEM format.
  required final pulumi.Input<String> certificateSigningRequest,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Algorithm to use to sign certificate requests. Valid values: `SHA256WITHRSA`, `SHA256WITHECDSA`, `SHA384WITHRSA`, `SHA384WITHECDSA`, `SHA512WITHRSA`, `SHA512WITHECDSA`.
  required final pulumi.Input<String> signingAlgorithm,

  /// Template to use when issuing a certificate.
  /// See [ACM PCA Documentation](https://docs.aws.amazon.com/privateca/latest/userguide/UsingTemplates.html) for more information.
  final pulumi.Input<String?>? templateArn,

  /// Configures end of the validity period for the certificate. See validity block below.
  required final pulumi.Input<CertificateValidity> validity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiPassthrough': ?apiPassthrough,
      'certificateAuthorityArn': certificateAuthorityArn,
      'certificateSigningRequest': certificateSigningRequest,
      'region': ?region,
      'signingAlgorithm': signingAlgorithm,
      'templateArn': ?templateArn,
      'validity':
          pulumi.Input.mapInputValue<CertificateValidity, Map<String, dynamic>>(
            validity,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiPassthrough: pulumi.decodeOptionalInput(
        map['apiPassthrough'],
        pulumi.decodeString,
      ),
      certificateAuthorityArn: pulumi.decodeInput(
        map['certificateAuthorityArn'],
        pulumi.decodeString,
      ),
      certificateSigningRequest: pulumi.decodeInput(
        map['certificateSigningRequest'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      signingAlgorithm: pulumi.decodeInput(
        map['signingAlgorithm'],
        pulumi.decodeString,
      ),
      templateArn: pulumi.decodeOptionalInput(
        map['templateArn'],
        pulumi.decodeString,
      ),
      validity: pulumi.decodeObjectInput(
        map['validity'],
        CertificateValidity.fromMap,
      ),
    );
  }
}
