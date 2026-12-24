// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Utilization metrics values for a single VM.
class const VmUtilizationMetrics({
  /// Average CPU usage, percent.
  final pulumi.Input<int?>? cpuAveragePercent,

  /// Max CPU usage, percent.
  final pulumi.Input<int?>? cpuMaxPercent,

  /// Average disk IO rate, in kilobytes per second.
  final pulumi.Input<String?>? diskIoRateAverageKbps,

  /// Max disk IO rate, in kilobytes per second.
  final pulumi.Input<String?>? diskIoRateMaxKbps,

  /// Average memory usage, percent.
  final pulumi.Input<int?>? memoryAveragePercent,

  /// Max memory usage, percent.
  final pulumi.Input<int?>? memoryMaxPercent,

  /// Average network throughput (combined transmit-rates and receive-rates), in kilobytes per second.
  final pulumi.Input<String?>? networkThroughputAverageKbps,

  /// Max network throughput (combined transmit-rates and receive-rates), in kilobytes per second.
  final pulumi.Input<String?>? networkThroughputMaxKbps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuAveragePercent': ?cpuAveragePercent,
      'cpuMaxPercent': ?cpuMaxPercent,
      'diskIoRateAverageKbps': ?diskIoRateAverageKbps,
      'diskIoRateMaxKbps': ?diskIoRateMaxKbps,
      'memoryAveragePercent': ?memoryAveragePercent,
      'memoryMaxPercent': ?memoryMaxPercent,
      'networkThroughputAverageKbps': ?networkThroughputAverageKbps,
      'networkThroughputMaxKbps': ?networkThroughputMaxKbps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuAveragePercent: pulumi.decodeOptionalInput(
        map['cpuAveragePercent'],
        pulumi.decodeInt,
      ),
      cpuMaxPercent: pulumi.decodeOptionalInput(
        map['cpuMaxPercent'],
        pulumi.decodeInt,
      ),
      diskIoRateAverageKbps: pulumi.decodeOptionalInput(
        map['diskIoRateAverageKbps'],
        pulumi.decodeString,
      ),
      diskIoRateMaxKbps: pulumi.decodeOptionalInput(
        map['diskIoRateMaxKbps'],
        pulumi.decodeString,
      ),
      memoryAveragePercent: pulumi.decodeOptionalInput(
        map['memoryAveragePercent'],
        pulumi.decodeInt,
      ),
      memoryMaxPercent: pulumi.decodeOptionalInput(
        map['memoryMaxPercent'],
        pulumi.decodeInt,
      ),
      networkThroughputAverageKbps: pulumi.decodeOptionalInput(
        map['networkThroughputAverageKbps'],
        pulumi.decodeString,
      ),
      networkThroughputMaxKbps: pulumi.decodeOptionalInput(
        map['networkThroughputMaxKbps'],
        pulumi.decodeString,
      ),
    );
  }
}
