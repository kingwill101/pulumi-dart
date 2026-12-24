// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A copy activity for Microsoft Fabric Lakehouse Table sink.
class const LakeHouseTableSinkResponse({
  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// The maximum concurrent connection count for the sink data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Specify the partition column names from sink columns. Type: array of objects (or Expression with resultType array of objects).
  final pulumi.Input<dynamic>? partitionNameList,

  /// Create partitions in folder structure based on one or multiple columns. Each distinct column value (pair) will be a new partition. Possible values include: "None", "PartitionByKey".
  final pulumi.Input<dynamic>? partitionOption,

  /// Sink retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sinkRetryCount,

  /// Sink retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sinkRetryWait,

  /// The type of table action for Lakehouse Table sink. Possible values include: "None", "Append", "Overwrite".
  final pulumi.Input<dynamic>? tableActionOption,

  /// Copy sink type.
  /// Expected value is 'LakeHouseTableSink'.
  required final pulumi.Input<String> type,

  /// Write batch size. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? writeBatchSize,

  /// Write batch timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? writeBatchTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableMetricsCollection': ?disableMetricsCollection,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'partitionNameList': ?partitionNameList,
      'partitionOption': ?partitionOption,
      'sinkRetryCount': ?sinkRetryCount,
      'sinkRetryWait': ?sinkRetryWait,
      'tableActionOption': ?tableActionOption,
      'type': type,
      'writeBatchSize': ?writeBatchSize,
      'writeBatchTimeout': ?writeBatchTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      partitionNameList: pulumi.decodeOptionalInput(
        map['partitionNameList'],
        (value) => value,
      ),
      partitionOption: pulumi.decodeOptionalInput(
        map['partitionOption'],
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
      tableActionOption: pulumi.decodeOptionalInput(
        map['tableActionOption'],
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
