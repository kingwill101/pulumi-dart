// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorCapacityAutoscalingScaleOutPolicy({
  /// CPU utilization percentage threshold at which you want connector scale out to be triggered.
  final pulumi.Input<int?>? cpuUtilizationPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuUtilizationPercentage': ?cpuUtilizationPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuUtilizationPercentage: pulumi.decodeOptionalInput(
        map['cpuUtilizationPercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
