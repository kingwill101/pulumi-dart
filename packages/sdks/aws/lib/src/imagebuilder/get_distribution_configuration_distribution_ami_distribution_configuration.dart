// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_distribution_configuration_distribution_ami_distribution_configuration_launch_permission.dart';

class const GetDistributionConfigurationDistributionAmiDistributionConfiguration({
  /// Key-value map of tags to apply to distributed AMI.
  required final pulumi.Input<Map<String, String>> amiTags,

  /// Description of the container distribution configuration.
  required final pulumi.Input<String> description,

  /// ARN of KMS Key to encrypt AMI.
  required final pulumi.Input<String> kmsKeyId,

  /// Nested list of EC2 launch permissions.
  required final pulumi.Input<
    List<
      GetDistributionConfigurationDistributionAmiDistributionConfigurationLaunchPermission
    >
  >
  launchPermissions,

  /// Name of the distribution configuration.
  required final pulumi.Input<String> name,

  /// Set of target AWS Account identifiers.
  required final pulumi.Input<List<String>> targetAccountIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amiTags': amiTags,
      'description': description,
      'kmsKeyId': kmsKeyId,
      'launchPermissions':
          pulumi.Input.mapInputValue<
            List<
              GetDistributionConfigurationDistributionAmiDistributionConfigurationLaunchPermission
            >,
            List<Map<String, dynamic>>
          >(
            launchPermissions,
            (value) =>
                pulumi.Input.encodeList<
                  GetDistributionConfigurationDistributionAmiDistributionConfigurationLaunchPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'targetAccountIds': targetAccountIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amiTags: pulumi.decodeInput(
        map['amiTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeInput(map['kmsKeyId'], pulumi.decodeString),
      launchPermissions: pulumi.decodeInput(
        map['launchPermissions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionConfigurationDistributionAmiDistributionConfigurationLaunchPermission
              .fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      targetAccountIds: pulumi.decodeInput(
        map['targetAccountIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
