// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_acmpca_certificate_authority_certificate_certificate_authority_certificate_args_doc}
/// The set of arguments for CertificateAuthorityCertificate.
/// {@endtemplate}
/// {@macro pulumi_acmpca_certificate_authority_certificate_certificate_authority_certificate_args_doc}
class const CertificateAuthorityCertificateArgs({
  /// PEM-encoded certificate for the Certificate Authority.
  required final pulumi.Input<String> certificate,

  /// ARN of the Certificate Authority.
  required final pulumi.Input<String> certificateAuthorityArn,

  /// PEM-encoded certificate chain that includes any intermediate certificates and chains up to root CA. Required for subordinate Certificate Authorities. Not allowed for root Certificate Authorities.
  final pulumi.Input<String?>? certificateChain,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': certificate,
      'certificateAuthorityArn': certificateAuthorityArn,
      'certificateChain': ?certificateChain,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      certificateAuthorityArn: pulumi.decodeInput(
        map['certificateAuthorityArn'],
        pulumi.decodeString,
      ),
      certificateChain: pulumi.decodeOptionalInput(
        map['certificateChain'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
