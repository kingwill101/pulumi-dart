// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_config_zonal_config_minimum_healthy_hosts_per_zone.dart';

class const DeploymentConfigZonalConfig({
  /// The period of time, in seconds, that CodeDeploy must wait after completing a deployment to the first Availability Zone. CodeDeploy will wait this amount of time before starting a deployment to the second Availability Zone. If you don't specify a value for `firstZoneMonitorDurationInSeconds`, then CodeDeploy uses the `monitorDurationInSeconds` value for the first Availability Zone.
  final pulumi.Input<int?>? firstZoneMonitorDurationInSeconds,

  /// The number or percentage of instances that must remain available per Availability Zone during a deployment. If you don't specify a value under `minimumHealthyHostsPerZone`, then CodeDeploy uses a default value of 0 percent. This block is more documented below.
  final pulumi.Input<DeploymentConfigZonalConfigMinimumHealthyHostsPerZone?>?
  minimumHealthyHostsPerZone,

  /// The period of time, in seconds, that CodeDeploy must wait after completing a deployment to an Availability Zone. CodeDeploy will wait this amount of time before starting a deployment to the next Availability Zone. If you don't specify a `monitorDurationInSeconds`, CodeDeploy starts deploying to the next Availability Zone immediately.
  final pulumi.Input<int?>? monitorDurationInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firstZoneMonitorDurationInSeconds': ?firstZoneMonitorDurationInSeconds,
      'minimumHealthyHostsPerZone':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentConfigZonalConfigMinimumHealthyHostsPerZone,
            Map<String, dynamic>
          >(minimumHealthyHostsPerZone, (value) => value.toMap()),
      'monitorDurationInSeconds': ?monitorDurationInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firstZoneMonitorDurationInSeconds: pulumi.decodeOptionalInput(
        map['firstZoneMonitorDurationInSeconds'],
        pulumi.decodeInt,
      ),
      minimumHealthyHostsPerZone: pulumi.decodeOptionalObjectInput(
        map['minimumHealthyHostsPerZone'],
        DeploymentConfigZonalConfigMinimumHealthyHostsPerZone.fromMap,
      ),
      monitorDurationInSeconds: pulumi.decodeOptionalInput(
        map['monitorDurationInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
