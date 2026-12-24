// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom data to use for sizing optimizations.
class const VirtualMachinePreferencesSizingOptimizationCustomParametersResponse({
  /// Optional. Type of statistical aggregation of a resource utilization data, on which to base the sizing metrics.
  required final pulumi.Input<String> aggregationMethod,

  /// Optional. Desired percentage of CPU usage. Must be in the interval [1, 100] (or 0 for default value).
  required final pulumi.Input<int> cpuUsagePercentage,

  /// Optional. Desired percentage of memory usage. Must be in the interval [1, 100] (or 0 for default value).
  required final pulumi.Input<int> memoryUsagePercentage,

  /// Optional. Desired increase factor of storage, relative to currently used storage. Must be in the interval [1.0, 2.0] (or 0 for default value).
  required final pulumi.Input<double> storageMultiplier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationMethod': aggregationMethod,
      'cpuUsagePercentage': cpuUsagePercentage,
      'memoryUsagePercentage': memoryUsagePercentage,
      'storageMultiplier': storageMultiplier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationMethod: pulumi.decodeInput(
        map['aggregationMethod'],
        pulumi.decodeString,
      ),
      cpuUsagePercentage: pulumi.decodeInput(
        map['cpuUsagePercentage'],
        pulumi.decodeInt,
      ),
      memoryUsagePercentage: pulumi.decodeInput(
        map['memoryUsagePercentage'],
        pulumi.decodeInt,
      ),
      storageMultiplier: pulumi.decodeInput(
        map['storageMultiplier'],
        pulumi.decodeNumber,
      ),
    );
  }
}
