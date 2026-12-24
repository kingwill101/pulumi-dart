// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Utilization metrics values for a single VM.
class const VmUtilizationMetricsResponse({
  /// Average CPU usage, percent.
  required final pulumi.Input<int> cpuAveragePercent,

  /// Max CPU usage, percent.
  required final pulumi.Input<int> cpuMaxPercent,

  /// Average disk IO rate, in kilobytes per second.
  required final pulumi.Input<String> diskIoRateAverageKbps,

  /// Max disk IO rate, in kilobytes per second.
  required final pulumi.Input<String> diskIoRateMaxKbps,

  /// Average memory usage, percent.
  required final pulumi.Input<int> memoryAveragePercent,

  /// Max memory usage, percent.
  required final pulumi.Input<int> memoryMaxPercent,

  /// Average network throughput (combined transmit-rates and receive-rates), in kilobytes per second.
  required final pulumi.Input<String> networkThroughputAverageKbps,

  /// Max network throughput (combined transmit-rates and receive-rates), in kilobytes per second.
  required final pulumi.Input<String> networkThroughputMaxKbps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuAveragePercent': cpuAveragePercent,
      'cpuMaxPercent': cpuMaxPercent,
      'diskIoRateAverageKbps': diskIoRateAverageKbps,
      'diskIoRateMaxKbps': diskIoRateMaxKbps,
      'memoryAveragePercent': memoryAveragePercent,
      'memoryMaxPercent': memoryMaxPercent,
      'networkThroughputAverageKbps': networkThroughputAverageKbps,
      'networkThroughputMaxKbps': networkThroughputMaxKbps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuAveragePercent: pulumi.decodeInput(
        map['cpuAveragePercent'],
        pulumi.decodeInt,
      ),
      cpuMaxPercent: pulumi.decodeInput(map['cpuMaxPercent'], pulumi.decodeInt),
      diskIoRateAverageKbps: pulumi.decodeInput(
        map['diskIoRateAverageKbps'],
        pulumi.decodeString,
      ),
      diskIoRateMaxKbps: pulumi.decodeInput(
        map['diskIoRateMaxKbps'],
        pulumi.decodeString,
      ),
      memoryAveragePercent: pulumi.decodeInput(
        map['memoryAveragePercent'],
        pulumi.decodeInt,
      ),
      memoryMaxPercent: pulumi.decodeInput(
        map['memoryMaxPercent'],
        pulumi.decodeInt,
      ),
      networkThroughputAverageKbps: pulumi.decodeInput(
        map['networkThroughputAverageKbps'],
        pulumi.decodeString,
      ),
      networkThroughputMaxKbps: pulumi.decodeInput(
        map['networkThroughputMaxKbps'],
        pulumi.decodeString,
      ),
    );
  }
}
