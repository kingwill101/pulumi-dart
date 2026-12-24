// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sap_landscape_monitor_metric_thresholds.dart';
import 'sap_landscape_monitor_properties_grouping.dart';

/// {@template pulumi_workloads_sap_landscape_monitor_args_doc}
/// The set of arguments for SapLandscapeMonitor.
/// {@endtemplate}
/// {@macro pulumi_workloads_sap_landscape_monitor_args_doc}
class const SapLandscapeMonitorArgs({
  /// Gets or sets the SID groupings by landscape and Environment.
  final pulumi.Input<SapLandscapeMonitorPropertiesGrouping?>? grouping,

  /// Name of the SAP monitor resource.
  required final pulumi.Input<String> monitorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the list Top Metric Thresholds for SAP Landscape Monitor Dashboard
  final pulumi.Input<List<SapLandscapeMonitorMetricThresholds>?>?
  topMetricsThresholds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grouping':
          ?pulumi.Input.mapOptionalInputValue<
            SapLandscapeMonitorPropertiesGrouping,
            Map<String, dynamic>
          >(grouping, (value) => value.toMap()),
      'monitorName': monitorName,
      'resourceGroupName': resourceGroupName,
      'topMetricsThresholds':
          ?pulumi.Input.mapOptionalInputValue<
            List<SapLandscapeMonitorMetricThresholds>,
            List<Map<String, dynamic>>
          >(
            topMetricsThresholds,
            (value) =>
                pulumi.Input.encodeList<
                  SapLandscapeMonitorMetricThresholds,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grouping: pulumi.decodeOptionalObjectInput(
        map['grouping'],
        SapLandscapeMonitorPropertiesGrouping.fromMap,
      ),
      monitorName: pulumi.decodeInput(map['monitorName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      topMetricsThresholds: pulumi.decodeOptionalInput(
        map['topMetricsThresholds'],
        (value) => pulumi.decodeObjectList(
          value,
          SapLandscapeMonitorMetricThresholds.fromMap,
        ),
      ),
    );
  }
}
