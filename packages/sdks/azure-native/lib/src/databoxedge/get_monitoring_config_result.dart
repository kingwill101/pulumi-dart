// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_configuration_response.dart';
import 'system_data_response.dart';

/// Result data returned by getMonitoringConfig.
class const GetMonitoringConfigResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The path ID that uniquely identifies the object.
  final String? id,

  /// The metrics configuration details
  final List<MetricConfigurationResponse>? metricConfigurations,

  /// The object name.
  final String? name,

  /// Metadata pertaining to creation and last modification of MonitoringConfiguration
  final SystemDataResponse? systemData,

  /// The hierarchical type of the object.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'metricConfigurations': ?switch (metricConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            MetricConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metricConfigurations: pulumi.decodeOptional(
        map['metricConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, MetricConfigurationResponse.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
