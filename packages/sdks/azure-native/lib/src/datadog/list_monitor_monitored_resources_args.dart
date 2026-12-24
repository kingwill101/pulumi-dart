// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datadog_list_monitor_monitored_resources_args_doc}
/// Arguments for listMonitorMonitoredResources.
/// {@endtemplate}
/// {@macro pulumi_datadog_list_monitor_monitored_resources_args_doc}
class const ListMonitorMonitoredResourcesArgs({
  /// Monitor resource name
  required final pulumi.Input<String> monitorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monitorName': monitorName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monitorName: pulumi.decodeInput(map['monitorName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
