// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_policy.dart';

/// {@template pulumi_network_routing_intent_args_doc}
/// The set of arguments for RoutingIntent.
/// {@endtemplate}
/// {@macro pulumi_network_routing_intent_args_doc}
class const RoutingIntentArgs({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The resource group name of the RoutingIntent.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the per VirtualHub singleton Routing Intent resource.
  final pulumi.Input<String?>? routingIntentName,

  /// List of routing policies.
  final pulumi.Input<List<RoutingPolicy>?>? routingPolicies,

  /// The name of the VirtualHub.
  required final pulumi.Input<String> virtualHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'routingIntentName': ?routingIntentName,
      'routingPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoutingPolicy>,
            List<Map<String, dynamic>>
          >(
            routingPolicies,
            (value) =>
                pulumi.Input.encodeList<RoutingPolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'virtualHubName': virtualHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routingIntentName: pulumi.decodeOptionalInput(
        map['routingIntentName'],
        pulumi.decodeString,
      ),
      routingPolicies: pulumi.decodeOptionalInput(
        map['routingPolicies'],
        (value) => pulumi.decodeObjectList(value, RoutingPolicy.fromMap),
      ),
      virtualHubName: pulumi.decodeInput(
        map['virtualHubName'],
        pulumi.decodeString,
      ),
    );
  }
}
