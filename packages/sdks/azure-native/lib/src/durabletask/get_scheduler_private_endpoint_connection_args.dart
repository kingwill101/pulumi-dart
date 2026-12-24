// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_durabletask_get_scheduler_private_endpoint_connection_args_doc}
/// Arguments for getSchedulerPrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_durabletask_get_scheduler_private_endpoint_connection_args_doc}
class const GetSchedulerPrivateEndpointConnectionArgs({
  /// The name of the private endpoint connection associated with the Azure resource.
  required final pulumi.Input<String> privateEndpointConnectionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Scheduler
  required final pulumi.Input<String> schedulerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateEndpointConnectionName': privateEndpointConnectionName,
      'resourceGroupName': resourceGroupName,
      'schedulerName': schedulerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateEndpointConnectionName: pulumi.decodeInput(
        map['privateEndpointConnectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schedulerName: pulumi.decodeInput(
        map['schedulerName'],
        pulumi.decodeString,
      ),
    );
  }
}
