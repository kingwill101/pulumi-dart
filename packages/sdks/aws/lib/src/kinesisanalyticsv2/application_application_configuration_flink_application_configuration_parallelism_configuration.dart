// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationApplicationConfigurationFlinkApplicationConfigurationParallelismConfiguration({
  /// Whether the Kinesis Data Analytics service can increase the parallelism of the application in response to increased throughput.
  final pulumi.Input<bool?>? autoScalingEnabled,

  /// Whether the application uses the default parallelism for the Kinesis Data Analytics service. Valid values: `CUSTOM`, `DEFAULT`. Set this attribute to `CUSTOM` in order for any specified `autoScalingEnabled`, `parallelism`, or `parallelismPerKpu` attribute values to be effective.
  required final pulumi.Input<String> configurationType,

  /// Initial number of parallel tasks that a Flink-based application can perform.
  final pulumi.Input<int?>? parallelism,

  /// Number of parallel tasks that a Flink-based application can perform per Kinesis Processing Unit (KPU) used by the application.
  final pulumi.Input<int?>? parallelismPerKpu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoScalingEnabled': ?autoScalingEnabled,
      'configurationType': configurationType,
      'parallelism': ?parallelism,
      'parallelismPerKpu': ?parallelismPerKpu,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoScalingEnabled: pulumi.decodeOptionalInput(
        map['autoScalingEnabled'],
        pulumi.decodeBool,
      ),
      configurationType: pulumi.decodeInput(
        map['configurationType'],
        pulumi.decodeString,
      ),
      parallelism: pulumi.decodeOptionalInput(
        map['parallelism'],
        pulumi.decodeInt,
      ),
      parallelismPerKpu: pulumi.decodeOptionalInput(
        map['parallelismPerKpu'],
        pulumi.decodeInt,
      ),
    );
  }
}
