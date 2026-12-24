// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_routing_rule_response.dart';

/// Type representing an application traffic policy as a property of an agentic application.
class const ApplicationTrafficRoutingPolicyResponse({
  /// Methodology used to route traffic to the application's deployments.
  final pulumi.Input<String?>? protocol,

  /// Gets or sets the collection of traffic routing rules.
  final pulumi.Input<List<TrafficRoutingRuleResponse>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'protocol': ?protocol,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrafficRoutingRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  TrafficRoutingRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, TrafficRoutingRuleResponse.fromMap),
      ),
    );
  }
}
