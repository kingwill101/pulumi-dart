// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDropletAutoscaleConfig({
  /// Cooldown duration
  required final pulumi.Input<int> cooldownMinutes,

  /// Max number of members
  required final pulumi.Input<int> maxInstances,

  /// Min number of members
  required final pulumi.Input<int> minInstances,

  /// CPU target threshold
  required final pulumi.Input<double> targetCpuUtilization,

  /// Memory target threshold
  required final pulumi.Input<double> targetMemoryUtilization,

  /// Target number of members
  required final pulumi.Input<int> targetNumberInstances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cooldownMinutes': cooldownMinutes,
      'maxInstances': maxInstances,
      'minInstances': minInstances,
      'targetCpuUtilization': targetCpuUtilization,
      'targetMemoryUtilization': targetMemoryUtilization,
      'targetNumberInstances': targetNumberInstances,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cooldownMinutes: pulumi.decodeInput(
        map['cooldownMinutes'],
        pulumi.decodeInt,
      ),
      maxInstances: pulumi.decodeInput(map['maxInstances'], pulumi.decodeInt),
      minInstances: pulumi.decodeInput(map['minInstances'], pulumi.decodeInt),
      targetCpuUtilization: pulumi.decodeInput(
        map['targetCpuUtilization'],
        pulumi.decodeNumber,
      ),
      targetMemoryUtilization: pulumi.decodeInput(
        map['targetMemoryUtilization'],
        pulumi.decodeNumber,
      ),
      targetNumberInstances: pulumi.decodeInput(
        map['targetNumberInstances'],
        pulumi.decodeInt,
      ),
    );
  }
}
