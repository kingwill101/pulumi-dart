// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_routing_rule.dart';

/// Type representing an application traffic policy as a property of an agentic application.
class const ApplicationTrafficRoutingPolicy({
  /// Methodology used to route traffic to the application's deployments.
  final pulumi.Input<dynamic>? protocol,

  /// Gets or sets the collection of traffic routing rules.
  final pulumi.Input<List<TrafficRoutingRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'protocol': ?protocol,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrafficRoutingRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  TrafficRoutingRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, TrafficRoutingRule.fromMap),
      ),
    );
  }
}
