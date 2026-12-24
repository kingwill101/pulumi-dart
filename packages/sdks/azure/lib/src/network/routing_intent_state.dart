// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_intent_routing_policy.dart';

/// Input properties used for looking up and filtering RoutingIntent resources.
class const RoutingIntentState({
  /// The name which should be used for this Virtual Hub Routing Intent. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `routingPolicy` blocks as defined below.
  final pulumi.Input<List<RoutingIntentRoutingPolicy>?>? routingPolicies,

  /// The resource ID of the Virtual Hub. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? virtualHubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'routingPolicies':
          ?pulumi.Input.mapOptionalInputValue<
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
      'virtualHubId': ?virtualHubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      routingPolicies: pulumi.decodeOptionalInput(
        map['routingPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, RoutingIntentRoutingPolicy.fromMap),
      ),
      virtualHubId: pulumi.decodeOptionalInput(
        map['virtualHubId'],
        pulumi.decodeString,
      ),
    );
  }
}
