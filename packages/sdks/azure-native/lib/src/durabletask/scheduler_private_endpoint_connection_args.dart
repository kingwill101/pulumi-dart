// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_link_service_connection_state.dart';

/// {@template pulumi_durabletask_scheduler_private_endpoint_connection_args_doc}
/// The set of arguments for SchedulerPrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_durabletask_scheduler_private_endpoint_connection_args_doc}
class const SchedulerPrivateEndpointConnectionArgs({
  /// The name of the private endpoint connection associated with the Azure resource.
  final pulumi.Input<String?>? privateEndpointConnectionName,

  /// A collection of information about the state of the connection between service consumer and provider.
  required final pulumi.Input<PrivateLinkServiceConnectionState>
  privateLinkServiceConnectionState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Scheduler
  required final pulumi.Input<String> schedulerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateEndpointConnectionName': ?privateEndpointConnectionName,
      'privateLinkServiceConnectionState':
          pulumi.Input.mapInputValue<
            PrivateLinkServiceConnectionState,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'schedulerName': schedulerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateEndpointConnectionName: pulumi.decodeOptionalInput(
        map['privateEndpointConnectionName'],
        pulumi.decodeString,
      ),
      privateLinkServiceConnectionState: pulumi.decodeObjectInput(
        map['privateLinkServiceConnectionState'],
        PrivateLinkServiceConnectionState.fromMap,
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
