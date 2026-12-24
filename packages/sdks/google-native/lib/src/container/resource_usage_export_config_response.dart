// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'big_query_destination_response.dart';
import 'consumption_metering_config_response.dart';

/// Configuration for exporting cluster resource usages.
class const ResourceUsageExportConfigResponse({
  /// Configuration to use BigQuery as usage export destination.
  required final pulumi.Input<BigQueryDestinationResponse> bigqueryDestination,

  /// Configuration to enable resource consumption metering.
  required final pulumi.Input<ConsumptionMeteringConfigResponse>
  consumptionMeteringConfig,

  /// Whether to enable network egress metering for this cluster. If enabled, a daemonset will be created in the cluster to meter network egress traffic.
  required final pulumi.Input<bool> enableNetworkEgressMetering,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryDestination':
          pulumi.Input.mapInputValue<
            BigQueryDestinationResponse,
            Map<String, dynamic>
          >(bigqueryDestination, (value) => value.toMap()),
      'consumptionMeteringConfig':
          pulumi.Input.mapInputValue<
            ConsumptionMeteringConfigResponse,
            Map<String, dynamic>
          >(consumptionMeteringConfig, (value) => value.toMap()),
      'enableNetworkEgressMetering': enableNetworkEgressMetering,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryDestination: pulumi.decodeObjectInput(
        map['bigqueryDestination'],
        BigQueryDestinationResponse.fromMap,
      ),
      consumptionMeteringConfig: pulumi.decodeObjectInput(
        map['consumptionMeteringConfig'],
        ConsumptionMeteringConfigResponse.fromMap,
      ),
      enableNetworkEgressMetering: pulumi.decodeInput(
        map['enableNetworkEgressMetering'],
        pulumi.decodeBool,
      ),
    );
  }
}
