// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GraphQLApiEnhancedMetricsConfig({
  /// How data source metrics will be emitted to CloudWatch. Valid values: `FULL_REQUEST_DATA_SOURCE_METRICS`, `PER_DATA_SOURCE_METRICS`
  required final pulumi.Input<String> dataSourceLevelMetricsBehavior,

  /// How operation metrics will be emitted to CloudWatch. Valid values: `ENABLED`, `DISABLED`
  required final pulumi.Input<String> operationLevelMetricsConfig,

  /// How resolver metrics will be emitted to CloudWatch. Valid values: `FULL_REQUEST_RESOLVER_METRICS`, `PER_RESOLVER_METRICS`
  required final pulumi.Input<String> resolverLevelMetricsBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSourceLevelMetricsBehavior': dataSourceLevelMetricsBehavior,
      'operationLevelMetricsConfig': operationLevelMetricsConfig,
      'resolverLevelMetricsBehavior': resolverLevelMetricsBehavior,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSourceLevelMetricsBehavior: pulumi.decodeInput(
        map['dataSourceLevelMetricsBehavior'],
        pulumi.decodeString,
      ),
      operationLevelMetricsConfig: pulumi.decodeInput(
        map['operationLevelMetricsConfig'],
        pulumi.decodeString,
      ),
      resolverLevelMetricsBehavior: pulumi.decodeInput(
        map['resolverLevelMetricsBehavior'],
        pulumi.decodeString,
      ),
    );
  }
}
