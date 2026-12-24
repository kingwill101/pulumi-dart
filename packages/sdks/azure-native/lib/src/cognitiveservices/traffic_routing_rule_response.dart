// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a rule for routing traffic to a specific deployment.
class const TrafficRoutingRuleResponse({
  /// The unique identifier of the deployment to which traffic is routed by this rule.
  final pulumi.Input<String?>? deploymentId,

  /// A user-provided description for this traffic routing rule.
  final pulumi.Input<String?>? description,

  /// The identifier of this traffic routing rule.
  final pulumi.Input<String?>? ruleId,

  /// Gets or sets the percentage of traffic allocated to this instance.
  final pulumi.Input<int?>? trafficPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentId': ?deploymentId,
      'description': ?description,
      'ruleId': ?ruleId,
      'trafficPercentage': ?trafficPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ruleId: pulumi.decodeOptionalInput(map['ruleId'], pulumi.decodeString),
      trafficPercentage: pulumi.decodeOptionalInput(
        map['trafficPercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
