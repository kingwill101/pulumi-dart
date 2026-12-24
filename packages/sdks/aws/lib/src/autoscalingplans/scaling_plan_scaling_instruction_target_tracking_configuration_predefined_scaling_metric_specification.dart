// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScalingPlanScalingInstructionTargetTrackingConfigurationPredefinedScalingMetricSpecification({
  /// Metric type. Valid values: `ALBRequestCountPerTarget`, `ASGAverageCPUUtilization`, `ASGAverageNetworkIn`, `ASGAverageNetworkOut`, `DynamoDBReadCapacityUtilization`, `DynamoDBWriteCapacityUtilization`, `ECSServiceAverageCPUUtilization`, `ECSServiceAverageMemoryUtilization`, `EC2SpotFleetRequestAverageCPUUtilization`, `EC2SpotFleetRequestAverageNetworkIn`, `EC2SpotFleetRequestAverageNetworkOut`, `RDSReaderAverageCPUUtilization`, `RDSReaderAverageDatabaseConnections`.
  required final pulumi.Input<String> predefinedScalingMetricType,

  /// Identifies the resource associated with the metric type.
  final pulumi.Input<String?>? resourceLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predefinedScalingMetricType': predefinedScalingMetricType,
      'resourceLabel': ?resourceLabel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      predefinedScalingMetricType: pulumi.decodeInput(
        map['predefinedScalingMetricType'],
        pulumi.decodeString,
      ),
      resourceLabel: pulumi.decodeOptionalInput(
        map['resourceLabel'],
        pulumi.decodeString,
      ),
    );
  }
}
