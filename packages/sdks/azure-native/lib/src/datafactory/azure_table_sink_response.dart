// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A copy activity Azure Table sink.
class const AzureTableSinkResponse({
  /// Azure Table default partition key value. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? azureTableDefaultPartitionKeyValue,

  /// Azure Table insert type. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? azureTableInsertType,

  /// Azure Table partition key name. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? azureTablePartitionKeyName,

  /// Azure Table row key name. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? azureTableRowKeyName,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// The maximum concurrent connection count for the sink data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Sink retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sinkRetryCount,

  /// Sink retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sinkRetryWait,

  /// Copy sink type.
  /// Expected value is 'AzureTableSink'.
  required final pulumi.Input<String> type,

  /// Write batch size. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? writeBatchSize,

  /// Write batch timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? writeBatchTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureTableDefaultPartitionKeyValue': ?azureTableDefaultPartitionKeyValue,
      'azureTableInsertType': ?azureTableInsertType,
      'azureTablePartitionKeyName': ?azureTablePartitionKeyName,
      'azureTableRowKeyName': ?azureTableRowKeyName,
      'disableMetricsCollection': ?disableMetricsCollection,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'sinkRetryCount': ?sinkRetryCount,
      'sinkRetryWait': ?sinkRetryWait,
      'type': type,
      'writeBatchSize': ?writeBatchSize,
      'writeBatchTimeout': ?writeBatchTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureTableDefaultPartitionKeyValue: pulumi.decodeOptionalInput(
        map['azureTableDefaultPartitionKeyValue'],
        (value) => value,
      ),
      azureTableInsertType: pulumi.decodeOptionalInput(
        map['azureTableInsertType'],
        (value) => value,
      ),
      azureTablePartitionKeyName: pulumi.decodeOptionalInput(
        map['azureTablePartitionKeyName'],
        (value) => value,
      ),
      azureTableRowKeyName: pulumi.decodeOptionalInput(
        map['azureTableRowKeyName'],
        (value) => value,
      ),
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      sinkRetryCount: pulumi.decodeOptionalInput(
        map['sinkRetryCount'],
        (value) => value,
      ),
      sinkRetryWait: pulumi.decodeOptionalInput(
        map['sinkRetryWait'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      writeBatchSize: pulumi.decodeOptionalInput(
        map['writeBatchSize'],
        (value) => value,
      ),
      writeBatchTimeout: pulumi.decodeOptionalInput(
        map['writeBatchTimeout'],
        (value) => value,
      ),
    );
  }
}
