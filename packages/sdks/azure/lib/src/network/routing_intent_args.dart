// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_intent_routing_policy.dart';

/// {@template pulumi_network_routing_intent_routing_intent_args_doc}
/// The set of arguments for RoutingIntent.
/// {@endtemplate}
/// {@macro pulumi_network_routing_intent_routing_intent_args_doc}
class const RoutingIntentArgs({
  /// The name which should be used for this Virtual Hub Routing Intent. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `routingPolicy` blocks as defined below.
  required final pulumi.Input<List<RoutingIntentRoutingPolicy>> routingPolicies,

  /// The resource ID of the Virtual Hub. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualHubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'routingPolicies':
          pulumi.Input.mapInputValue<
            List<RoutingIntentRoutingPolicy>,
            List<Map<String, dynamic>>
          >(
            routingPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  RoutingIntentRoutingPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualHubId': virtualHubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      routingPolicies: pulumi.decodeInput(
        map['routingPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, RoutingIntentRoutingPolicy.fromMap),
      ),
      virtualHubId: pulumi.decodeInput(
        map['virtualHubId'],
        pulumi.decodeString,
      ),
    );
  }
}
