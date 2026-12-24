// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties for dependent entities, i.e. child entities
class DependenciesSignalGroupResponse {
  /// Aggregation type for child dependencies.
  final pulumi.Input<String> aggregationType;

  /// Degraded threshold for aggregating the propagated health state of child dependencies. Can be either an absolute number that is greater than 0, or a percentage between 1-100%. The entity will be considered degraded when the number of not healthy child dependents (unhealthy, degraded, unknown) is equal to or above the threshold value. Must only be set when AggregationType is 'Thresholds'.
  final pulumi.Input<String?>? degradedThreshold;

  /// Unhealthy threshold for aggregating the propagated health state of child dependencies. Can be either an absolute number that is greater than 0, or a percentage between 1-100%. The entity will be considered unhealthy when the number of not healthy child dependents (unhealthy, degraded, unknown) is equal to or above the threshold value. Must only be set when AggregationType is 'Thresholds'.
  final pulumi.Input<String?>? unhealthyThreshold;

  /// Creates a new [DependenciesSignalGroupResponse].
  /// [aggregationType] Aggregation type for child dependencies.
  /// [degradedThreshold] Degraded threshold for aggregating the propagated health state of child dependencies. Can be either an absolute number that is greater than 0, or a percentage between 1-100%. The entity will be considered degraded when the number of not healthy child dependents (unhealthy, degraded, unknown) is equal to or above the threshold value. Must only be set when AggregationType is 'Thresholds'.
  /// [unhealthyThreshold] Unhealthy threshold for aggregating the propagated health state of child dependencies. Can be either an absolute number that is greater than 0, or a percentage between 1-100%. The entity will be considered unhealthy when the number of not healthy child dependents (unhealthy, degraded, unknown) is equal to or above the threshold value. Must only be set when AggregationType is 'Thresholds'.
  new({
    pulumi.Input<String>? aggregationType,
    this.degradedThreshold,
    this.unhealthyThreshold,
  }) : aggregationType = aggregationType ?? pulumi.Input.fromValue('WorstOf');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationType': aggregationType,
      'degradedThreshold': ?degradedThreshold,
      'unhealthyThreshold': ?unhealthyThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationType: pulumi.decodeInput(
        map['aggregationType'],
        pulumi.decodeString,
      ),
      degradedThreshold: pulumi.decodeOptionalInput(
        map['degradedThreshold'],
        pulumi.decodeString,
      ),
      unhealthyThreshold: pulumi.decodeOptionalInput(
        map['unhealthyThreshold'],
        pulumi.decodeString,
      ),
    );
  }
}
