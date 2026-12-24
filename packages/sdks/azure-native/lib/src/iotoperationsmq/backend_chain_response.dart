// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'temporary_resource_limits_config_response.dart';

/// Desired properties of the Frontend Instances of the DMQTT Broker
class BackendChainResponse {
  /// Partitions is desired number of physical backend chains of the given distributed MQTT broker.
  final pulumi.Input<int> partitions;

  /// Redundancy Factor is desired numbers of broker instances in one chain.
  final pulumi.Input<int> redundancyFactor;

  /// Defines whether disk transfer is enabled or not.
  final pulumi.Input<bool?>? temporaryDiskTransferEnabled;

  /// Defines the percentage usage of buffer pool above which disk transfer will start.
  final pulumi.Input<int?>? temporaryDiskTransferHighWatermarkPercent;

  /// Defines the percentage usage of buffer pool below which disk transfer will stop.
  final pulumi.Input<int?>? temporaryDiskTransferLowWatermarkPercent;

  /// Defines the limits for memory usage percent of the backend instances of the MQTT broker.
  final pulumi.Input<int?>? temporaryMaxBackendMemUsagePercent;

  /// Defines the limits for resources of the backend instances of the MQTT broker.
  final pulumi.Input<TemporaryResourceLimitsConfigResponse?>?
  temporaryResourceLimits;

  /// Number of logical backend workers per pod.
  final pulumi.Input<int?>? workers;

  /// Creates a new [BackendChainResponse].
  /// [partitions] Partitions is desired number of physical backend chains of the given distributed MQTT broker.
  /// [redundancyFactor] Redundancy Factor is desired numbers of broker instances in one chain.
  /// [temporaryDiskTransferEnabled] Defines whether disk transfer is enabled or not.
  /// [temporaryDiskTransferHighWatermarkPercent] Defines the percentage usage of buffer pool above which disk transfer will start.
  /// [temporaryDiskTransferLowWatermarkPercent] Defines the percentage usage of buffer pool below which disk transfer will stop.
  /// [temporaryMaxBackendMemUsagePercent] Defines the limits for memory usage percent of the backend instances of the MQTT broker.
  /// [temporaryResourceLimits] Defines the limits for resources of the backend instances of the MQTT broker.
  /// [workers] Number of logical backend workers per pod.
  new({
    required this.partitions,
    required this.redundancyFactor,
    this.temporaryDiskTransferEnabled,
    this.temporaryDiskTransferHighWatermarkPercent,
    this.temporaryDiskTransferLowWatermarkPercent,
    this.temporaryMaxBackendMemUsagePercent,
    this.temporaryResourceLimits,
    pulumi.Input<int?>? workers,
  }) : workers = workers ?? pulumi.Input.fromValue(1);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partitions': partitions,
      'redundancyFactor': redundancyFactor,
      'temporaryDiskTransferEnabled': ?temporaryDiskTransferEnabled,
      'temporaryDiskTransferHighWatermarkPercent':
          ?temporaryDiskTransferHighWatermarkPercent,
      'temporaryDiskTransferLowWatermarkPercent':
          ?temporaryDiskTransferLowWatermarkPercent,
      'temporaryMaxBackendMemUsagePercent': ?temporaryMaxBackendMemUsagePercent,
      'temporaryResourceLimits':
          ?pulumi.Input.mapOptionalInputValue<
            TemporaryResourceLimitsConfigResponse,
            Map<String, dynamic>
          >(temporaryResourceLimits, (value) => value.toMap()),
      'workers': ?workers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partitions: pulumi.decodeInput(map['partitions'], pulumi.decodeInt),
      redundancyFactor: pulumi.decodeInput(
        map['redundancyFactor'],
        pulumi.decodeInt,
      ),
      temporaryDiskTransferEnabled: pulumi.decodeOptionalInput(
        map['temporaryDiskTransferEnabled'],
        pulumi.decodeBool,
      ),
      temporaryDiskTransferHighWatermarkPercent: pulumi.decodeOptionalInput(
        map['temporaryDiskTransferHighWatermarkPercent'],
        pulumi.decodeInt,
      ),
      temporaryDiskTransferLowWatermarkPercent: pulumi.decodeOptionalInput(
        map['temporaryDiskTransferLowWatermarkPercent'],
        pulumi.decodeInt,
      ),
      temporaryMaxBackendMemUsagePercent: pulumi.decodeOptionalInput(
        map['temporaryMaxBackendMemUsagePercent'],
        pulumi.decodeInt,
      ),
      temporaryResourceLimits: pulumi.decodeOptionalObjectInput(
        map['temporaryResourceLimits'],
        TemporaryResourceLimitsConfigResponse.fromMap,
      ),
      workers: pulumi.decodeOptionalInput(map['workers'], pulumi.decodeInt),
    );
  }
}
