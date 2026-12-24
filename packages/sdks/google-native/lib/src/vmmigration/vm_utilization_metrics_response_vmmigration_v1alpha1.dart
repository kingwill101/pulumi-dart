// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Utilization metrics values for a single VM.
class const VmUtilizationMetricsResponseVmmigrationV1alpha1({
  /// Average CPU usage, percent.
  required final pulumi.Input<int> cpuAverage,

  /// Average CPU usage, percent.
  required final pulumi.Input<int> cpuAveragePercent,

  /// Max CPU usage, percent.
  required final pulumi.Input<int> cpuMax,

  /// Max CPU usage, percent.
  required final pulumi.Input<int> cpuMaxPercent,

  /// Average disk IO rate, in kilobytes per second.
  required final pulumi.Input<String> diskIoRateAverage,

  /// Average disk IO rate, in kilobytes per second.
  required final pulumi.Input<String> diskIoRateAverageKbps,

  /// Max disk IO rate, in kilobytes per second.
  required final pulumi.Input<String> diskIoRateMax,

  /// Max disk IO rate, in kilobytes per second.
  required final pulumi.Input<String> diskIoRateMaxKbps,

  /// Average memory usage, percent.
  required final pulumi.Input<int> memoryAverage,

  /// Average memory usage, percent.
  required final pulumi.Input<int> memoryAveragePercent,

  /// Max memory usage, percent.
  required final pulumi.Input<int> memoryMax,

  /// Max memory usage, percent.
  required final pulumi.Input<int> memoryMaxPercent,

  /// Average network throughput (combined transmit-rates and receive-rates), in kilobytes per second.
  required final pulumi.Input<String> networkThroughputAverage,

  /// Average network throughput (combined transmit-rates and receive-rates), in kilobytes per second.
  required final pulumi.Input<String> networkThroughputAverageKbps,

  /// Max network throughput (combined transmit-rates and receive-rates), in kilobytes per second.
  required final pulumi.Input<String> networkThroughputMax,

  /// Max network throughput (combined transmit-rates and receive-rates), in kilobytes per second.
  required final pulumi.Input<String> networkThroughputMaxKbps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuAverage': cpuAverage,
      'cpuAveragePercent': cpuAveragePercent,
      'cpuMax': cpuMax,
      'cpuMaxPercent': cpuMaxPercent,
      'diskIoRateAverage': diskIoRateAverage,
      'diskIoRateAverageKbps': diskIoRateAverageKbps,
      'diskIoRateMax': diskIoRateMax,
      'diskIoRateMaxKbps': diskIoRateMaxKbps,
      'memoryAverage': memoryAverage,
      'memoryAveragePercent': memoryAveragePercent,
      'memoryMax': memoryMax,
      'memoryMaxPercent': memoryMaxPercent,
      'networkThroughputAverage': networkThroughputAverage,
      'networkThroughputAverageKbps': networkThroughputAverageKbps,
      'networkThroughputMax': networkThroughputMax,
      'networkThroughputMaxKbps': networkThroughputMaxKbps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuAverage: pulumi.decodeInput(map['cpuAverage'], pulumi.decodeInt),
      cpuAveragePercent: pulumi.decodeInput(
        map['cpuAveragePercent'],
        pulumi.decodeInt,
      ),
      cpuMax: pulumi.decodeInput(map['cpuMax'], pulumi.decodeInt),
      cpuMaxPercent: pulumi.decodeInput(map['cpuMaxPercent'], pulumi.decodeInt),
      diskIoRateAverage: pulumi.decodeInput(
        map['diskIoRateAverage'],
        pulumi.decodeString,
      ),
      diskIoRateAverageKbps: pulumi.decodeInput(
        map['diskIoRateAverageKbps'],
        pulumi.decodeString,
      ),
      diskIoRateMax: pulumi.decodeInput(
        map['diskIoRateMax'],
        pulumi.decodeString,
      ),
      diskIoRateMaxKbps: pulumi.decodeInput(
        map['diskIoRateMaxKbps'],
        pulumi.decodeString,
      ),
      memoryAverage: pulumi.decodeInput(map['memoryAverage'], pulumi.decodeInt),
      memoryAveragePercent: pulumi.decodeInput(
        map['memoryAveragePercent'],
        pulumi.decodeInt,
      ),
      memoryMax: pulumi.decodeInput(map['memoryMax'], pulumi.decodeInt),
      memoryMaxPercent: pulumi.decodeInput(
        map['memoryMaxPercent'],
        pulumi.decodeInt,
      ),
      networkThroughputAverage: pulumi.decodeInput(
        map['networkThroughputAverage'],
        pulumi.decodeString,
      ),
      networkThroughputAverageKbps: pulumi.decodeInput(
        map['networkThroughputAverageKbps'],
        pulumi.decodeString,
      ),
      networkThroughputMax: pulumi.decodeInput(
        map['networkThroughputMax'],
        pulumi.decodeString,
      ),
      networkThroughputMaxKbps: pulumi.decodeInput(
        map['networkThroughputMaxKbps'],
        pulumi.decodeString,
      ),
    );
  }
}
