// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a scaling policy related to an average load of a metric/resource of a service.
class const AverageServiceLoadScalingTriggerResponse({
  /// Enumerates the ways that a service can be partitioned.
  /// Expected value is 'AverageServiceLoadTrigger'.
  required final pulumi.Input<String> kind,

  /// The lower limit of the load below which a scale in operation should be performed.
  required final pulumi.Input<double> lowerLoadThreshold,

  /// The name of the metric for which usage should be tracked.
  required final pulumi.Input<String> metricName,

  /// The period in seconds on which a decision is made whether to scale or not. This property should come in ISO 8601 format "hh:mm:ss".
  required final pulumi.Input<String> scaleInterval,

  /// The upper limit of the load beyond which a scale out operation should be performed.
  required final pulumi.Input<double> upperLoadThreshold,

  /// Flag determines whether only the load of primary replica should be considered for scaling. If set to true, then trigger will only consider the load of primary replicas of stateful service. If set to false, trigger will consider load of all replicas. This parameter cannot be set to true for stateless service.
  required final pulumi.Input<bool> useOnlyPrimaryLoad,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'lowerLoadThreshold': lowerLoadThreshold,
      'metricName': metricName,
      'scaleInterval': scaleInterval,
      'upperLoadThreshold': upperLoadThreshold,
      'useOnlyPrimaryLoad': useOnlyPrimaryLoad,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      lowerLoadThreshold: pulumi.decodeInput(
        map['lowerLoadThreshold'],
        pulumi.decodeNumber,
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      scaleInterval: pulumi.decodeInput(
        map['scaleInterval'],
        pulumi.decodeString,
      ),
      upperLoadThreshold: pulumi.decodeInput(
        map['upperLoadThreshold'],
        pulumi.decodeNumber,
      ),
      useOnlyPrimaryLoad: pulumi.decodeInput(
        map['useOnlyPrimaryLoad'],
        pulumi.decodeBool,
      ),
    );
  }
}
