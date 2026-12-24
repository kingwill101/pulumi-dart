// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering HsmClientCertificate resources.
class const HsmClientCertificateState({
  /// ARN of the HSM Client Certificate.
  final pulumi.Input<String?>? arn,

  /// The identifier of the HSM client certificate.
  final pulumi.Input<String?>? hsmClientCertificateIdentifier,

  /// The public key that the Amazon Redshift cluster will use to connect to the HSM. You must register the public key in the HSM.
  final pulumi.Input<String?>? hsmClientCertificatePublicKey,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'hsmClientCertificateIdentifier': ?hsmClientCertificateIdentifier,
      'hsmClientCertificatePublicKey': ?hsmClientCertificatePublicKey,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      hsmClientCertificateIdentifier: pulumi.decodeOptionalInput(
        map['hsmClientCertificateIdentifier'],
        pulumi.decodeString,
      ),
      hsmClientCertificatePublicKey: pulumi.decodeOptionalInput(
        map['hsmClientCertificatePublicKey'],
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
    );
  }
}
