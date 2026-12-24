// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'big_query_destination.dart';
import 'consumption_metering_config.dart';

/// Configuration for exporting cluster resource usages.
class const ResourceUsageExportConfig({
  /// Configuration to use BigQuery as usage export destination.
  final pulumi.Input<BigQueryDestination?>? bigqueryDestination,

  /// Configuration to enable resource consumption metering.
  final pulumi.Input<ConsumptionMeteringConfig?>? consumptionMeteringConfig,

  /// Whether to enable network egress metering for this cluster. If enabled, a daemonset will be created in the cluster to meter network egress traffic.
  final pulumi.Input<bool?>? enableNetworkEgressMetering,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryDestination':
          ?pulumi.Input.mapOptionalInputValue<
            BigQueryDestination,
            Map<String, dynamic>
          >(bigqueryDestination, (value) => value.toMap()),
      'consumptionMeteringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConsumptionMeteringConfig,
            Map<String, dynamic>
          >(consumptionMeteringConfig, (value) => value.toMap()),
      'enableNetworkEgressMetering': ?enableNetworkEgressMetering,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryDestination: pulumi.decodeOptionalObjectInput(
        map['bigqueryDestination'],
        BigQueryDestination.fromMap,
      ),
      consumptionMeteringConfig: pulumi.decodeOptionalObjectInput(
        map['consumptionMeteringConfig'],
        ConsumptionMeteringConfig.fromMap,
      ),
      enableNetworkEgressMetering: pulumi.decodeOptionalInput(
        map['enableNetworkEgressMetering'],
        pulumi.decodeBool,
      ),
    );
  }
}
