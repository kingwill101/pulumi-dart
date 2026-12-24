// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkcloud_get_metrics_configuration_args_doc}
/// Arguments for getMetricsConfiguration.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_get_metrics_configuration_args_doc}
class const GetMetricsConfigurationArgs({
  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// The name of the metrics configuration for the cluster.
  required final pulumi.Input<String> metricsConfigurationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'metricsConfigurationName': metricsConfigurationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      metricsConfigurationName: pulumi.decodeInput(
        map['metricsConfigurationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
