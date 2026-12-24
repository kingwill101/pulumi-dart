import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_analytics_query_signal_definition_properties.dart';
import 'prometheus_metrics_signal_definition_properties.dart';
import 'resource_metric_signal_definition_properties.dart';

/// {@template pulumi_monitor_signal_definition_args_doc}
/// The set of arguments for SignalDefinition.
/// {@endtemplate}
/// {@macro pulumi_monitor_signal_definition_args_doc}
class const SignalDefinitionArgs({
  /// The name of the Azure Monitor Workspace. The name is case insensitive
  required final pulumi.Input<String> azureMonitorWorkspaceName,

  /// Name of health model resource
  required final pulumi.Input<String> healthModelName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the signal definition. Must be unique within a health model.
  final pulumi.Input<String?>? signalDefinitionName,
}) {
  /// Typed view of [properties].
  pulumi.Output<SignalDefinitionArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<SignalDefinitionArgsPropertiesUnion?>(
            input,
            (value) => value == null
                ? null
                : SignalDefinitionArgsPropertiesUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorWorkspaceName': azureMonitorWorkspaceName,
      'healthModelName': healthModelName,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'signalDefinitionName': ?signalDefinitionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorWorkspaceName: pulumi.decodeInput(
        map['azureMonitorWorkspaceName'],
        pulumi.decodeString,
      ),
      healthModelName: pulumi.decodeInput(
        map['healthModelName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      signalDefinitionName: pulumi.decodeOptionalInput(
        map['signalDefinitionName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'signalKind' wire property.
sealed class SignalDefinitionArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SignalDefinitionArgsPropertiesUnion item => item,
    ResourceMetricSignalDefinitionProperties item =>
      SignalDefinitionArgsPropertiesUnionAsResourceMetricSignalDefinitionProperties(
        item,
      ),
    LogAnalyticsQuerySignalDefinitionProperties item =>
      SignalDefinitionArgsPropertiesUnionAsLogAnalyticsQuerySignalDefinitionProperties(
        item,
      ),
    PrometheusMetricsSignalDefinitionProperties item =>
      SignalDefinitionArgsPropertiesUnionAsPrometheusMetricsSignalDefinitionProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SignalDefinitionArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SignalDefinitionArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['signalKind']) {
    'AzureResourceMetric' =>
      SignalDefinitionArgsPropertiesUnionAsResourceMetricSignalDefinitionProperties(
        ResourceMetricSignalDefinitionProperties.fromMap(map),
      ),
    'LogAnalyticsQuery' =>
      SignalDefinitionArgsPropertiesUnionAsLogAnalyticsQuerySignalDefinitionProperties(
        LogAnalyticsQuerySignalDefinitionProperties.fromMap(map),
      ),
    'PrometheusMetricsQuery' =>
      SignalDefinitionArgsPropertiesUnionAsPrometheusMetricsSignalDefinitionProperties(
        PrometheusMetricsSignalDefinitionProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SignalDefinitionArgsPropertiesUnion discriminator',
    ),
  };
}

final class const SignalDefinitionArgsPropertiesUnionAsResourceMetricSignalDefinitionProperties(
  final ResourceMetricSignalDefinitionProperties value,
) extends SignalDefinitionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'signalKind': 'AzureResourceMetric',
    ...value.toMap(),
  };
}

final class const SignalDefinitionArgsPropertiesUnionAsLogAnalyticsQuerySignalDefinitionProperties(
  final LogAnalyticsQuerySignalDefinitionProperties value,
) extends SignalDefinitionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'signalKind': 'LogAnalyticsQuery',
    ...value.toMap(),
  };
}

final class const SignalDefinitionArgsPropertiesUnionAsPrometheusMetricsSignalDefinitionProperties(
  final PrometheusMetricsSignalDefinitionProperties value,
) extends SignalDefinitionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'signalKind': 'PrometheusMetricsQuery',
    ...value.toMap(),
  };
}
