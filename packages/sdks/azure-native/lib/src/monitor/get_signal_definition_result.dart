import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_analytics_query_signal_definition_properties_response.dart';
import 'prometheus_metrics_signal_definition_properties_response.dart';
import 'resource_metric_signal_definition_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSignalDefinition.
class const GetSignalDefinitionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The resource-specific properties for this resource.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetSignalDefinitionResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetSignalDefinitionResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'signalKind' wire property.
sealed class GetSignalDefinitionResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetSignalDefinitionResultPropertiesUnion item => item,
    ResourceMetricSignalDefinitionPropertiesResponse item =>
      GetSignalDefinitionResultPropertiesUnionAsResourceMetricSignalDefinitionPropertiesResponse(
        item,
      ),
    LogAnalyticsQuerySignalDefinitionPropertiesResponse item =>
      GetSignalDefinitionResultPropertiesUnionAsLogAnalyticsQuerySignalDefinitionPropertiesResponse(
        item,
      ),
    PrometheusMetricsSignalDefinitionPropertiesResponse item =>
      GetSignalDefinitionResultPropertiesUnionAsPrometheusMetricsSignalDefinitionPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetSignalDefinitionResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetSignalDefinitionResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['signalKind']) {
    'AzureResourceMetric' =>
      GetSignalDefinitionResultPropertiesUnionAsResourceMetricSignalDefinitionPropertiesResponse(
        ResourceMetricSignalDefinitionPropertiesResponse.fromMap(map),
      ),
    'LogAnalyticsQuery' =>
      GetSignalDefinitionResultPropertiesUnionAsLogAnalyticsQuerySignalDefinitionPropertiesResponse(
        LogAnalyticsQuerySignalDefinitionPropertiesResponse.fromMap(map),
      ),
    'PrometheusMetricsQuery' =>
      GetSignalDefinitionResultPropertiesUnionAsPrometheusMetricsSignalDefinitionPropertiesResponse(
        PrometheusMetricsSignalDefinitionPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetSignalDefinitionResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetSignalDefinitionResultPropertiesUnionAsResourceMetricSignalDefinitionPropertiesResponse(
  final ResourceMetricSignalDefinitionPropertiesResponse value,
) extends GetSignalDefinitionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'signalKind': 'AzureResourceMetric',
    ...value.toMap(),
  };
}

final class const GetSignalDefinitionResultPropertiesUnionAsLogAnalyticsQuerySignalDefinitionPropertiesResponse(
  final LogAnalyticsQuerySignalDefinitionPropertiesResponse value,
) extends GetSignalDefinitionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'signalKind': 'LogAnalyticsQuery',
    ...value.toMap(),
  };
}

final class const GetSignalDefinitionResultPropertiesUnionAsPrometheusMetricsSignalDefinitionPropertiesResponse(
  final PrometheusMetricsSignalDefinitionPropertiesResponse value,
) extends GetSignalDefinitionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'signalKind': 'PrometheusMetricsQuery',
    ...value.toMap(),
  };
}
