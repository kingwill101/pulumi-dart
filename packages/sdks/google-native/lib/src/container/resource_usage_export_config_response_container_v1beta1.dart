// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'big_query_destination_response_container_v1beta1.dart';
import 'consumption_metering_config_response_container_v1beta1.dart';

/// Configuration for exporting cluster resource usages.
class const ResourceUsageExportConfigResponseContainerV1beta1({
  /// Configuration to use BigQuery as usage export destination.
  required final pulumi.Input<BigQueryDestinationResponseContainerV1beta1>
  bigqueryDestination,

  /// Configuration to enable resource consumption metering.
  required final pulumi.Input<ConsumptionMeteringConfigResponseContainerV1beta1>
  consumptionMeteringConfig,

  /// Whether to enable network egress metering for this cluster. If enabled, a daemonset will be created in the cluster to meter network egress traffic.
  required final pulumi.Input<bool> enableNetworkEgressMetering,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryDestination':
          pulumi.Input.mapInputValue<
            BigQueryDestinationResponseContainerV1beta1,
            Map<String, dynamic>
          >(bigqueryDestination, (value) => value.toMap()),
      'consumptionMeteringConfig':
          pulumi.Input.mapInputValue<
            ConsumptionMeteringConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(consumptionMeteringConfig, (value) => value.toMap()),
      'enableNetworkEgressMetering': enableNetworkEgressMetering,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryDestination: pulumi.decodeObjectInput(
        map['bigqueryDestination'],
        BigQueryDestinationResponseContainerV1beta1.fromMap,
      ),
      consumptionMeteringConfig: pulumi.decodeObjectInput(
        map['consumptionMeteringConfig'],
        ConsumptionMeteringConfigResponseContainerV1beta1.fromMap,
      ),
      enableNetworkEgressMetering: pulumi.decodeInput(
        map['enableNetworkEgressMetering'],
        pulumi.decodeBool,
      ),
    );
  }
}
