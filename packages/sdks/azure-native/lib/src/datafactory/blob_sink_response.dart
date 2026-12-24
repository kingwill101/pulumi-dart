// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metadata_item_response.dart';

/// A copy activity Azure Blob sink.
class const BlobSinkResponse({
  /// Blob writer add header. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? blobWriterAddHeader,

  /// Blob writer date time format. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? blobWriterDateTimeFormat,

  /// Blob writer overwrite files. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? blobWriterOverwriteFiles,

  /// The type of copy behavior for copy sink.
  final pulumi.Input<dynamic>? copyBehavior,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// The maximum concurrent connection count for the sink data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Specify the custom metadata to be added to sink data. Type: array of objects (or Expression with resultType array of objects).
  final pulumi.Input<List<MetadataItemResponse>?>? metadata,

  /// Sink retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sinkRetryCount,

  /// Sink retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sinkRetryWait,

  /// Copy sink type.
  /// Expected value is 'BlobSink'.
  required final pulumi.Input<String> type,

  /// Write batch size. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? writeBatchSize,

  /// Write batch timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? writeBatchTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobWriterAddHeader': ?blobWriterAddHeader,
      'blobWriterDateTimeFormat': ?blobWriterDateTimeFormat,
      'blobWriterOverwriteFiles': ?blobWriterOverwriteFiles,
      'copyBehavior': ?copyBehavior,
      'disableMetricsCollection': ?disableMetricsCollection,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetadataItemResponse>,
            List<Map<String, dynamic>>
          >(
            metadata,
            (value) =>
                pulumi.Input.encodeList<
                  MetadataItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sinkRetryCount': ?sinkRetryCount,
      'sinkRetryWait': ?sinkRetryWait,
      'type': type,
      'writeBatchSize': ?writeBatchSize,
      'writeBatchTimeout': ?writeBatchTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobWriterAddHeader: pulumi.decodeOptionalInput(
        map['blobWriterAddHeader'],
        (value) => value,
      ),
      blobWriterDateTimeFormat: pulumi.decodeOptionalInput(
        map['blobWriterDateTimeFormat'],
        (value) => value,
      ),
      blobWriterOverwriteFiles: pulumi.decodeOptionalInput(
        map['blobWriterOverwriteFiles'],
        (value) => value,
      ),
      copyBehavior: pulumi.decodeOptionalInput(
        map['copyBehavior'],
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
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeObjectList(value, MetadataItemResponse.fromMap),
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
