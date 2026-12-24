// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'big_query_destination_container_v1beta1.dart';
import 'consumption_metering_config_container_v1beta1.dart';

/// Configuration for exporting cluster resource usages.
class const ResourceUsageExportConfigContainerV1beta1({
  /// Configuration to use BigQuery as usage export destination.
  final pulumi.Input<BigQueryDestinationContainerV1beta1?>? bigqueryDestination,

  /// Configuration to enable resource consumption metering.
  final pulumi.Input<ConsumptionMeteringConfigContainerV1beta1?>?
  consumptionMeteringConfig,

  /// Whether to enable network egress metering for this cluster. If enabled, a daemonset will be created in the cluster to meter network egress traffic.
  final pulumi.Input<bool?>? enableNetworkEgressMetering,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryDestination':
          ?pulumi.Input.mapOptionalInputValue<
            BigQueryDestinationContainerV1beta1,
            Map<String, dynamic>
          >(bigqueryDestination, (value) => value.toMap()),
      'consumptionMeteringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConsumptionMeteringConfigContainerV1beta1,
            Map<String, dynamic>
          >(consumptionMeteringConfig, (value) => value.toMap()),
      'enableNetworkEgressMetering': ?enableNetworkEgressMetering,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryDestination: pulumi.decodeOptionalObjectInput(
        map['bigqueryDestination'],
        BigQueryDestinationContainerV1beta1.fromMap,
      ),
      consumptionMeteringConfig: pulumi.decodeOptionalObjectInput(
        map['consumptionMeteringConfig'],
        ConsumptionMeteringConfigContainerV1beta1.fromMap,
      ),
      enableNetworkEgressMetering: pulumi.decodeOptionalInput(
        map['enableNetworkEgressMetering'],
        pulumi.decodeBool,
      ),
    );
  }
}
