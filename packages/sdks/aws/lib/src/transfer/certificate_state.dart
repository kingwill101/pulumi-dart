// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Certificate resources.
class const CertificateState({
  /// Date when the certificate becomes active
  final pulumi.Input<String?>? activeDate,

  /// ARN of the certificate
  final pulumi.Input<String?>? arn,

  /// Valid certificate file required for the transfer.
  final pulumi.Input<String?>? certificate,

  /// Optional list of certificate that make up the chain for the certificate that is being imported.
  final pulumi.Input<String?>? certificateChain,

  /// Unique identifier for the AS2 certificate
  final pulumi.Input<String?>? certificateId,

  /// Short description that helps identify the certificate.
  final pulumi.Input<String?>? description,

  /// Date when the certificate becomes inactive
  final pulumi.Input<String?>? inactiveDate,

  /// Private key associated with the certificate being imported.
  final pulumi.Input<String?>? privateKey,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Whether a certificate is being used for signing or encryption. The valid values are SIGNING and ENCRYPTION.
  final pulumi.Input<String?>? usage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDate': ?activeDate,
      'arn': ?arn,
      'certificate': ?certificate,
      'certificateChain': ?certificateChain,
      'certificateId': ?certificateId,
      'description': ?description,
      'inactiveDate': ?inactiveDate,
      'privateKey': ?privateKey,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'usage': ?usage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDate: pulumi.decodeOptionalInput(
        map['activeDate'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      certificateChain: pulumi.decodeOptionalInput(
        map['certificateChain'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      inactiveDate: pulumi.decodeOptionalInput(
        map['inactiveDate'],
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      usage: pulumi.decodeOptionalInput(map['usage'], pulumi.decodeString),
    );
  }
}
