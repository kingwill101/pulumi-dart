// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerPoolSetOverrides({
  /// The pool ID to use when all other pools are detected as unhealthy.
  final pulumi.Input<String?>? fallbackPool,

  /// The default weight for pools not listed in `poolWeights`. The declarative alternative to `random_steering.default_weight`; mutually exclusive with `randomSteering`.
  final pulumi.Input<double?>? poolDefaultWeight,

  /// A mapping of pool IDs to custom weights, relative to the other pools. The declarative alternative to `random_steering.pool_weights`; mutually exclusive with `randomSteering`.
  final pulumi.Input<Map<String, double>?>? poolWeights,

  /// A flat, ordered list of pool IDs to route the matched audience to. Replaces the resolved topology with exactly these pools. Mutually exclusive with `fixedResponse`.
  final pulumi.Input<List<String>?>? pools,

  /// Steering Policy for this load balancer.
  final pulumi.Input<String?>? steeringPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fallbackPool': ?fallbackPool,
      'poolDefaultWeight': ?poolDefaultWeight,
      'poolWeights': ?poolWeights,
      'pools': ?pools,
      'steeringPolicy': ?steeringPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fallbackPool: pulumi.decodeOptionalInput(
        map['fallbackPool'],
        pulumi.decodeString,
      ),
      poolDefaultWeight: pulumi.decodeOptionalInput(
        map['poolDefaultWeight'],
        pulumi.decodeNumber,
      ),
      poolWeights: pulumi.decodeOptionalInput(
        map['poolWeights'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      pools: pulumi.decodeOptionalInput(
        map['pools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      steeringPolicy: pulumi.decodeOptionalInput(
        map['steeringPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
