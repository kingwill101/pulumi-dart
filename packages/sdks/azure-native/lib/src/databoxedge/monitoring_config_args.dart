// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_configuration.dart';

/// {@template pulumi_databoxedge_monitoring_config_args_doc}
/// The set of arguments for MonitoringConfig.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_monitoring_config_args_doc}
class const MonitoringConfigArgs({
  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// The metrics configuration details
  required final pulumi.Input<List<MetricConfiguration>> metricConfigurations,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The role name.
  required final pulumi.Input<String> roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'metricConfigurations':
          pulumi.Input.mapInputValue<
            List<MetricConfiguration>,
            List<Map<String, dynamic>>
          >(
            metricConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  MetricConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'roleName': roleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      metricConfigurations: pulumi.decodeInput(
        map['metricConfigurations'],
        (value) => pulumi.decodeObjectList(value, MetricConfiguration.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeInput(map['roleName'], pulumi.decodeString),
    );
  }
}
