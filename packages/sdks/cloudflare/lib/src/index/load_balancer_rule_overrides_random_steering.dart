// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerRuleOverridesRandomSteering({
  /// The default weight for pools in the load balancer that are not specified in the poolWeights map. An omitted value inherits the load balancer's default weight.
  final pulumi.Input<double?>? defaultWeight,

  /// A mapping of pool IDs to custom weights. The weight is relative to other pools in the load balancer.
  final pulumi.Input<Map<String, double>?>? poolWeights,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultWeight': ?defaultWeight,
      'poolWeights': ?poolWeights,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultWeight: pulumi.decodeOptionalInput(
        map['defaultWeight'],
        pulumi.decodeNumber,
      ),
      poolWeights: pulumi.decodeOptionalInput(
        map['poolWeights'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
    );
  }
}
