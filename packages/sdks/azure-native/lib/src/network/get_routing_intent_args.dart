// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_routing_intent_args_doc}
/// Arguments for getRoutingIntent.
/// {@endtemplate}
/// {@macro pulumi_network_get_routing_intent_args_doc}
class const GetRoutingIntentArgs({
  /// The resource group name of the RoutingIntent.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the RoutingIntent.
  required final pulumi.Input<String> routingIntentName,

  /// The name of the VirtualHub.
  required final pulumi.Input<String> virtualHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'routingIntentName': routingIntentName,
      'virtualHubName': virtualHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routingIntentName: pulumi.decodeInput(
        map['routingIntentName'],
        pulumi.decodeString,
      ),
      virtualHubName: pulumi.decodeInput(
        map['virtualHubName'],
        pulumi.decodeString,
      ),
    );
  }
}
