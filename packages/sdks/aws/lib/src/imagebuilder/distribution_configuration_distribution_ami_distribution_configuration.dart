// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_configuration_distribution_ami_distribution_configuration_launch_permission.dart';

class const DistributionConfigurationDistributionAmiDistributionConfiguration({
  /// Key-value map of tags to apply to the distributed AMI.
  final pulumi.Input<Map<String, String>?>? amiTags,

  /// Description to apply to the distributed AMI.
  final pulumi.Input<String?>? description,

  /// ARN of the KMS Key to encrypt the distributed AMI.
  final pulumi.Input<String?>? kmsKeyId,

  /// Configuration block of EC2 launch permissions to apply to the distributed AMI. Detailed below.
  final pulumi.Input<
    DistributionConfigurationDistributionAmiDistributionConfigurationLaunchPermission?
  >?
  launchPermission,

  /// Name to apply to the distributed AMI.
  final pulumi.Input<String?>? name,

  /// Set of AWS Account identifiers to distribute the AMI.
  final pulumi.Input<List<String>?>? targetAccountIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amiTags': ?amiTags,
      'description': ?description,
      'kmsKeyId': ?kmsKeyId,
      'launchPermission':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionConfigurationDistributionAmiDistributionConfigurationLaunchPermission,
            Map<String, dynamic>
          >(launchPermission, (value) => value.toMap()),
      'name': ?name,
      'targetAccountIds': ?targetAccountIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amiTags: pulumi.decodeOptionalInput(
        map['amiTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      launchPermission: pulumi.decodeOptionalObjectInput(
        map['launchPermission'],
        DistributionConfigurationDistributionAmiDistributionConfigurationLaunchPermission
            .fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      targetAccountIds: pulumi.decodeOptionalInput(
        map['targetAccountIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
