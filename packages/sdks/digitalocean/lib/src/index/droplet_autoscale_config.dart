// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DropletAutoscaleConfig({
  /// The cooldown duration between scaling events for the Droplet Autoscale pool.
  final pulumi.Input<int?>? cooldownMinutes,

  /// The maximum number of instances to maintain in the Droplet Autoscale pool.
  final pulumi.Input<int?>? maxInstances,

  /// The minimum number of instances to maintain in the Droplet Autoscale pool.
  final pulumi.Input<int?>? minInstances,

  /// The target average CPU load (in range `[0, 1]`) to maintain in the Droplet Autoscale pool.
  final pulumi.Input<double?>? targetCpuUtilization,

  /// The target average Memory load (in range `[0, 1]`) to maintain in the Droplet Autoscale
  /// pool.
  final pulumi.Input<double?>? targetMemoryUtilization,

  /// The static number of instances to maintain in the pool Droplet Autoscale pool. This
  /// argument cannot be used with any other config options.
  final pulumi.Input<int?>? targetNumberInstances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cooldownMinutes': ?cooldownMinutes,
      'maxInstances': ?maxInstances,
      'minInstances': ?minInstances,
      'targetCpuUtilization': ?targetCpuUtilization,
      'targetMemoryUtilization': ?targetMemoryUtilization,
      'targetNumberInstances': ?targetNumberInstances,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cooldownMinutes: pulumi.decodeOptionalInput(
        map['cooldownMinutes'],
        pulumi.decodeInt,
      ),
      maxInstances: pulumi.decodeOptionalInput(
        map['maxInstances'],
        pulumi.decodeInt,
      ),
      minInstances: pulumi.decodeOptionalInput(
        map['minInstances'],
        pulumi.decodeInt,
      ),
      targetCpuUtilization: pulumi.decodeOptionalInput(
        map['targetCpuUtilization'],
        pulumi.decodeNumber,
      ),
      targetMemoryUtilization: pulumi.decodeOptionalInput(
        map['targetMemoryUtilization'],
        pulumi.decodeNumber,
      ),
      targetNumberInstances: pulumi.decodeOptionalInput(
        map['targetNumberInstances'],
        pulumi.decodeInt,
      ),
    );
  }
}
