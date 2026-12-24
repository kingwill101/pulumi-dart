// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering HsmConfiguration resources.
class const HsmConfigurationState({
  /// ARN of the HSM Client Certificate.
  final pulumi.Input<String?>? arn,

  /// A text description of the HSM configuration to be created.
  final pulumi.Input<String?>? description,

  /// The identifier to be assigned to the new Amazon Redshift HSM configuration.
  final pulumi.Input<String?>? hsmConfigurationIdentifier,

  /// The IP address that the Amazon Redshift cluster must use to access the HSM.
  final pulumi.Input<String?>? hsmIpAddress,

  /// The name of the partition in the HSM where the Amazon Redshift clusters will store their database encryption keys.
  final pulumi.Input<String?>? hsmPartitionName,

  /// The password required to access the HSM partition.
  final pulumi.Input<String?>? hsmPartitionPassword,

  /// The HSMs public certificate file. When using Cloud HSM, the file name is server.pem.
  final pulumi.Input<String?>? hsmServerPublicCertificate,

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
      'description': ?description,
      'hsmConfigurationIdentifier': ?hsmConfigurationIdentifier,
      'hsmIpAddress': ?hsmIpAddress,
      'hsmPartitionName': ?hsmPartitionName,
      'hsmPartitionPassword': ?hsmPartitionPassword,
      'hsmServerPublicCertificate': ?hsmServerPublicCertificate,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      hsmConfigurationIdentifier: pulumi.decodeOptionalInput(
        map['hsmConfigurationIdentifier'],
        pulumi.decodeString,
      ),
      hsmIpAddress: pulumi.decodeOptionalInput(
        map['hsmIpAddress'],
        pulumi.decodeString,
      ),
      hsmPartitionName: pulumi.decodeOptionalInput(
        map['hsmPartitionName'],
        pulumi.decodeString,
      ),
      hsmPartitionPassword: pulumi.decodeOptionalInput(
        map['hsmPartitionPassword'],
        pulumi.decodeString,
      ),
      hsmServerPublicCertificate: pulumi.decodeOptionalInput(
        map['hsmServerPublicCertificate'],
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
