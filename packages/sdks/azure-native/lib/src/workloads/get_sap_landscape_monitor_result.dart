// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sap_landscape_monitor_metric_thresholds_response.dart';
import 'sap_landscape_monitor_properties_grouping_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSapLandscapeMonitor.
class const GetSapLandscapeMonitorResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the SID groupings by landscape and Environment.
  final SapLandscapeMonitorPropertiesGroupingResponse? grouping,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// State of provisioning of the SAP monitor.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Gets or sets the list Top Metric Thresholds for SAP Landscape Monitor Dashboard
  final List<SapLandscapeMonitorMetricThresholdsResponse>? topMetricsThresholds,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'grouping': ?grouping?.toMap(),
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'topMetricsThresholds': ?switch (topMetricsThresholds) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SapLandscapeMonitorMetricThresholdsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      grouping: pulumi.decodeNullableObject(
        map['grouping'],
        SapLandscapeMonitorPropertiesGroupingResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      topMetricsThresholds: pulumi.decodeOptional(
        map['topMetricsThresholds'],
        (value) => pulumi.decodeObjectList(
          value,
          SapLandscapeMonitorMetricThresholdsResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
