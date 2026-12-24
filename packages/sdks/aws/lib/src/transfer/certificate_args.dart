// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_transfer_certificate_certificate_args_doc}
/// The set of arguments for Certificate.
/// {@endtemplate}
/// {@macro pulumi_transfer_certificate_certificate_args_doc}
class const CertificateArgs({
  /// Valid certificate file required for the transfer.
  required final pulumi.Input<String> certificate,

  /// Optional list of certificate that make up the chain for the certificate that is being imported.
  final pulumi.Input<String?>? certificateChain,

  /// Short description that helps identify the certificate.
  final pulumi.Input<String?>? description,

  /// Private key associated with the certificate being imported.
  final pulumi.Input<String?>? privateKey,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Whether a certificate is being used for signing or encryption. The valid values are SIGNING and ENCRYPTION.
  required final pulumi.Input<String> usage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': certificate,
      'certificateChain': ?certificateChain,
      'description': ?description,
      'privateKey': ?privateKey,
      'region': ?region,
      'tags': ?tags,
      'usage': usage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      certificateChain: pulumi.decodeOptionalInput(
        map['certificateChain'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      usage: pulumi.decodeInput(map['usage'], pulumi.decodeString),
    );
  }
}
