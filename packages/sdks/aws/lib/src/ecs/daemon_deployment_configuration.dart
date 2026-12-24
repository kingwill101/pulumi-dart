// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daemon_deployment_configuration_alarms.dart';

class const DaemonDeploymentConfiguration({
  /// Alarm configuration for deployment monitoring. See Alarms below.
  final pulumi.Input<DaemonDeploymentConfigurationAlarms?>? alarms,

  /// Time in minutes to wait before considering a deployment successful. Valid values are between 0 and 1440. Defaults to `0`.
  final pulumi.Input<int?>? bakeTimeInMinutes,

  /// Percentage of tasks to drain during deployment. Valid values are between 0.0 and 100.0.
  final pulumi.Input<double?>? drainPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alarms':
          ?pulumi.Input.mapOptionalInputValue<
            DaemonDeploymentConfigurationAlarms,
            Map<String, dynamic>
          >(alarms, (value) => value.toMap()),
      'bakeTimeInMinutes': ?bakeTimeInMinutes,
      'drainPercent': ?drainPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarms: pulumi.decodeOptionalObjectInput(
        map['alarms'],
        DaemonDeploymentConfigurationAlarms.fromMap,
      ),
      bakeTimeInMinutes: pulumi.decodeOptionalInput(
        map['bakeTimeInMinutes'],
        pulumi.decodeInt,
      ),
      drainPercent: pulumi.decodeOptionalInput(
        map['drainPercent'],
        pulumi.decodeNumber,
      ),
    );
  }
}
