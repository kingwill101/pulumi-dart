// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_hsm_client_certificate_hsm_client_certificate_args_doc}
/// The set of arguments for HsmClientCertificate.
/// {@endtemplate}
/// {@macro pulumi_redshift_hsm_client_certificate_hsm_client_certificate_args_doc}
class const HsmClientCertificateArgs({
  /// The identifier of the HSM client certificate.
  required final pulumi.Input<String> hsmClientCertificateIdentifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hsmClientCertificateIdentifier': hsmClientCertificateIdentifier,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hsmClientCertificateIdentifier: pulumi.decodeInput(
        map['hsmClientCertificateIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
