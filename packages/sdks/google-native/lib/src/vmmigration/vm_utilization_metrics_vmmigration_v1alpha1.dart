// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Utilization metrics values for a single VM.
class const VmUtilizationMetricsVmmigrationV1alpha1({
  /// Average CPU usage, percent.
  final pulumi.Input<int?>? cpuAverage,

  /// Average CPU usage, percent.
  final pulumi.Input<int?>? cpuAveragePercent,

  /// Max CPU usage, percent.
  final pulumi.Input<int?>? cpuMax,

  /// Max CPU usage, percent.
  final pulumi.Input<int?>? cpuMaxPercent,

  /// Average disk IO rate, in kilobytes per second.
  final pulumi.Input<String?>? diskIoRateAverage,

  /// Average disk IO rate, in kilobytes per second.
  final pulumi.Input<String?>? diskIoRateAverageKbps,

  /// Max disk IO rate, in kilobytes per second.
  final pulumi.Input<String?>? diskIoRateMax,

  /// Max disk IO rate, in kilobytes per second.
  final pulumi.Input<String?>? diskIoRateMaxKbps,

  /// Average memory usage, percent.
  final pulumi.Input<int?>? memoryAverage,

  /// Average memory usage, percent.
  final pulumi.Input<int?>? memoryAveragePercent,

  /// Max memory usage, percent.
  final pulumi.Input<int?>? memoryMax,

  /// Max memory usage, percent.
  final pulumi.Input<int?>? memoryMaxPercent,

  /// Average network throughput (combined transmit-rates and receive-rates), in kilobytes per second.
  final pulumi.Input<String?>? networkThroughputAverage,

  /// Average network throughput (combined transmit-rates and receive-rates), in kilobytes per second.
  final pulumi.Input<String?>? networkThroughputAverageKbps,

  /// Max network throughput (combined transmit-rates and receive-rates), in kilobytes per second.
  final pulumi.Input<String?>? networkThroughputMax,

  /// Max network throughput (combined transmit-rates and receive-rates), in kilobytes per second.
  final pulumi.Input<String?>? networkThroughputMaxKbps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuAverage': ?cpuAverage,
      'cpuAveragePercent': ?cpuAveragePercent,
      'cpuMax': ?cpuMax,
      'cpuMaxPercent': ?cpuMaxPercent,
      'diskIoRateAverage': ?diskIoRateAverage,
      'diskIoRateAverageKbps': ?diskIoRateAverageKbps,
      'diskIoRateMax': ?diskIoRateMax,
      'diskIoRateMaxKbps': ?diskIoRateMaxKbps,
      'memoryAverage': ?memoryAverage,
      'memoryAveragePercent': ?memoryAveragePercent,
      'memoryMax': ?memoryMax,
      'memoryMaxPercent': ?memoryMaxPercent,
      'networkThroughputAverage': ?networkThroughputAverage,
      'networkThroughputAverageKbps': ?networkThroughputAverageKbps,
      'networkThroughputMax': ?networkThroughputMax,
      'networkThroughputMaxKbps': ?networkThroughputMaxKbps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuAverage: pulumi.decodeOptionalInput(
        map['cpuAverage'],
        pulumi.decodeInt,
      ),
      cpuAveragePercent: pulumi.decodeOptionalInput(
        map['cpuAveragePercent'],
        pulumi.decodeInt,
      ),
      cpuMax: pulumi.decodeOptionalInput(map['cpuMax'], pulumi.decodeInt),
      cpuMaxPercent: pulumi.decodeOptionalInput(
        map['cpuMaxPercent'],
        pulumi.decodeInt,
      ),
      diskIoRateAverage: pulumi.decodeOptionalInput(
        map['diskIoRateAverage'],
        pulumi.decodeString,
      ),
      diskIoRateAverageKbps: pulumi.decodeOptionalInput(
        map['diskIoRateAverageKbps'],
        pulumi.decodeString,
      ),
      diskIoRateMax: pulumi.decodeOptionalInput(
        map['diskIoRateMax'],
        pulumi.decodeString,
      ),
      diskIoRateMaxKbps: pulumi.decodeOptionalInput(
        map['diskIoRateMaxKbps'],
        pulumi.decodeString,
      ),
      memoryAverage: pulumi.decodeOptionalInput(
        map['memoryAverage'],
        pulumi.decodeInt,
      ),
      memoryAveragePercent: pulumi.decodeOptionalInput(
        map['memoryAveragePercent'],
        pulumi.decodeInt,
      ),
      memoryMax: pulumi.decodeOptionalInput(map['memoryMax'], pulumi.decodeInt),
      memoryMaxPercent: pulumi.decodeOptionalInput(
        map['memoryMaxPercent'],
        pulumi.decodeInt,
      ),
      networkThroughputAverage: pulumi.decodeOptionalInput(
        map['networkThroughputAverage'],
        pulumi.decodeString,
      ),
      networkThroughputAverageKbps: pulumi.decodeOptionalInput(
        map['networkThroughputAverageKbps'],
        pulumi.decodeString,
      ),
      networkThroughputMax: pulumi.decodeOptionalInput(
        map['networkThroughputMax'],
        pulumi.decodeString,
      ),
      networkThroughputMaxKbps: pulumi.decodeOptionalInput(
        map['networkThroughputMaxKbps'],
        pulumi.decodeString,
      ),
    );
  }
}
