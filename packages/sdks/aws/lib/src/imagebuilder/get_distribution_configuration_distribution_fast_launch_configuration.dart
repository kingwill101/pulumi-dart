// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_distribution_configuration_distribution_fast_launch_configuration_launch_template.dart';
import 'get_distribution_configuration_distribution_fast_launch_configuration_snapshot_configuration.dart';

class const GetDistributionConfigurationDistributionFastLaunchConfiguration({
  /// The account ID that this configuration applies to.
  required final pulumi.Input<String> accountId,

  /// A Boolean that represents the current state of faster launching for the Windows AMI.
  required final pulumi.Input<bool> enabled,

  /// Nested list of launch templates that the fast-launch enabled Windows AMI uses when it launches Windows instances to create pre-provisioned snapshots.
  required final pulumi.Input<
    List<
      GetDistributionConfigurationDistributionFastLaunchConfigurationLaunchTemplate
    >
  >
  launchTemplates,

  /// The maximum number of parallel instances that are launched for creating resources.
  required final pulumi.Input<int> maxParallelLaunches,

  /// Nested list of configurations for managing the number of snapshots that are created from pre-provisioned instances for the Windows AMI when faster launching is enabled.
  required final pulumi.Input<
    List<
      GetDistributionConfigurationDistributionFastLaunchConfigurationSnapshotConfiguration
    >
  >
  snapshotConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'enabled': enabled,
      'launchTemplates':
          pulumi.Input.mapInputValue<
            List<
              GetDistributionConfigurationDistributionFastLaunchConfigurationLaunchTemplate
            >,
            List<Map<String, dynamic>>
          >(
            launchTemplates,
            (value) =>
                pulumi.Input.encodeList<
                  GetDistributionConfigurationDistributionFastLaunchConfigurationLaunchTemplate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxParallelLaunches': maxParallelLaunches,
      'snapshotConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetDistributionConfigurationDistributionFastLaunchConfigurationSnapshotConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            snapshotConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDistributionConfigurationDistributionFastLaunchConfigurationSnapshotConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      launchTemplates: pulumi.decodeInput(
        map['launchTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionConfigurationDistributionFastLaunchConfigurationLaunchTemplate
              .fromMap,
        ),
      ),
      maxParallelLaunches: pulumi.decodeInput(
        map['maxParallelLaunches'],
        pulumi.decodeInt,
      ),
      snapshotConfigurations: pulumi.decodeInput(
        map['snapshotConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDistributionConfigurationDistributionFastLaunchConfigurationSnapshotConfiguration
              .fromMap,
        ),
      ),
    );
  }
}
