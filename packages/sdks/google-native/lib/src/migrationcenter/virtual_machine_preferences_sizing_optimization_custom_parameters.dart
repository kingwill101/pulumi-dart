// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_preferences_sizing_optimization_custom_parameters_aggregation_method.dart';

/// Custom data to use for sizing optimizations.
class const VirtualMachinePreferencesSizingOptimizationCustomParameters({
  /// Optional. Type of statistical aggregation of a resource utilization data, on which to base the sizing metrics.
  final pulumi.Input<
    VirtualMachinePreferencesSizingOptimizationCustomParametersAggregationMethod?
  >?
  aggregationMethod,

  /// Optional. Desired percentage of CPU usage. Must be in the interval [1, 100] (or 0 for default value).
  final pulumi.Input<int?>? cpuUsagePercentage,

  /// Optional. Desired percentage of memory usage. Must be in the interval [1, 100] (or 0 for default value).
  final pulumi.Input<int?>? memoryUsagePercentage,

  /// Optional. Desired increase factor of storage, relative to currently used storage. Must be in the interval [1.0, 2.0] (or 0 for default value).
  final pulumi.Input<double?>? storageMultiplier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationMethod':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePreferencesSizingOptimizationCustomParametersAggregationMethod,
            String
          >(aggregationMethod, (value) => value.wireValue),
      'cpuUsagePercentage': ?cpuUsagePercentage,
      'memoryUsagePercentage': ?memoryUsagePercentage,
      'storageMultiplier': ?storageMultiplier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationMethod: pulumi.decodeEnumOptionalInput(
        map['aggregationMethod'],
        VirtualMachinePreferencesSizingOptimizationCustomParametersAggregationMethod
            .fromValue,
      ),
      cpuUsagePercentage: pulumi.decodeOptionalInput(
        map['cpuUsagePercentage'],
        pulumi.decodeInt,
      ),
      memoryUsagePercentage: pulumi.decodeOptionalInput(
        map['memoryUsagePercentage'],
        pulumi.decodeInt,
      ),
      storageMultiplier: pulumi.decodeOptionalInput(
        map['storageMultiplier'],
        pulumi.decodeNumber,
      ),
    );
  }
}
