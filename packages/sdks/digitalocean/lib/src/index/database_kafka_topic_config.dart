// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseKafkaTopicConfig({
  /// The topic cleanup policy that describes whether messages should be deleted, compacted, or both when retention policies are violated.
  /// This may be one of "delete", "compact", or "compactDelete".
  final pulumi.Input<String?>? cleanupPolicy,

  /// The topic compression codecs used for a given topic.
  /// This may be one of "uncompressed", "gzip", "snappy", "lz4", "producer", "zstd". "uncompressed" indicates that there is no compression and "producer" retains the original compression codec set by the producer.
  final pulumi.Input<String?>? compressionType,

  /// The amount of time, in ms, that deleted records are retained.
  final pulumi.Input<String?>? deleteRetentionMs,

  /// The amount of time, in ms, to wait before deleting a topic log segment from the filesystem.
  final pulumi.Input<String?>? fileDeleteDelayMs,

  /// The number of messages accumulated on a topic partition before they are flushed to disk.
  final pulumi.Input<String?>? flushMessages,

  /// The maximum time, in ms, that a topic is kept in memory before being flushed to disk.
  final pulumi.Input<String?>? flushMs,

  /// The interval, in bytes, in which entries are added to the offset index.
  final pulumi.Input<String?>? indexIntervalBytes,

  /// The maximum time, in ms, that a particular message will remain uncompacted. This will not apply if the `compressionType` is set to "uncompressed" or it is set to `producer` and the producer is not using compression.
  final pulumi.Input<String?>? maxCompactionLagMs,

  /// The maximum size, in bytes, of a message.
  final pulumi.Input<String?>? maxMessageBytes,

  /// Determines whether down-conversion of message formats for consumers is enabled.
  final pulumi.Input<bool?>? messageDownConversionEnable,

  /// The version of the inter-broker protocol that will be used. This may be one of "0.8.0", "0.8.1", "0.8.2", "0.9.0", "0.10.0", "0.10.0-IV0", "0.10.0-IV1", "0.10.1", "0.10.1-IV0", "0.10.1-IV1", "0.10.1-IV2", "0.10.2", "0.10.2-IV0", "0.11.0", "0.11.0-IV0", "0.11.0-IV1", "0.11.0-IV2", "1.0", "1.0-IV0", "1.1", "1.1-IV0", "2.0", "2.0-IV0", "2.0-IV1", "2.1", "2.1-IV0", "2.1-IV1", "2.1-IV2", "2.2", "2.2-IV0", "2.2-IV1", "2.3", "2.3-IV0", "2.3-IV1", "2.4", "2.4-IV0", "2.4-IV1", "2.5", "2.5-IV0", "2.6", "2.6-IV0", "2.7", "2.7-IV0", "2.7-IV1", "2.7-IV2", "2.8", "2.8-IV0", "2.8-IV1", "3.0", "3.0-IV0", "3.0-IV1", "3.1", "3.1-IV0", "3.2", "3.2-IV0", "3.3", "3.3-IV0", "3.3-IV1", "3.3-IV2", "3.3-IV3", "3.4", "3.4-IV0", "3.5", "3.5-IV0", "3.5-IV1", "3.5-IV2", "3.6", "3.6-IV0", "3.6-IV1", "3.6-IV2".
  final pulumi.Input<String?>? messageFormatVersion,

  /// The maximum difference, in ms, between the timestamp specific in a message and when the broker receives the message.
  final pulumi.Input<String?>? messageTimestampDifferenceMaxMs,

  /// Specifies which timestamp to use for the message. This may be one of "createTime" or "logAppendTime".
  final pulumi.Input<String?>? messageTimestampType,

  /// A scale between 0.0 and 1.0 which controls the frequency of the compactor. Larger values mean more frequent compactions. This is often paired with `maxCompactionLagMs` to control the compactor frequency.
  final pulumi.Input<double?>? minCleanableDirtyRatio,
  final pulumi.Input<String?>? minCompactionLagMs,

  /// The number of replicas that must acknowledge a write before it is considered successful. -1 is a special setting to indicate that all nodes must ack a message before a write is considered successful. Default is 1, indicating at least 1 replica must acknowledge a write to be considered successful.
  final pulumi.Input<int?>? minInsyncReplicas,

  /// Determines whether to preallocate a file on disk when creating a new log segment within a topic.
  final pulumi.Input<bool?>? preallocate,

  /// The maximum size, in bytes, of a topic before messages are deleted. -1 is a special setting indicating that this setting has no limit.
  final pulumi.Input<String?>? retentionBytes,

  /// The maximum time, in ms, that a topic log file is retained before deleting it. -1 is a special setting indicating that this setting has no limit.
  final pulumi.Input<String?>? retentionMs,

  /// The maximum size, in bytes, of a single topic log file.
  final pulumi.Input<String?>? segmentBytes,

  /// The maximum size, in bytes, of the offset index.
  final pulumi.Input<String?>? segmentIndexBytes,

  /// The maximum time, in ms, subtracted from the scheduled segment disk flush time to avoid the thundering herd problem for segment flushing.
  final pulumi.Input<String?>? segmentJitterMs,

  /// The maximum time, in ms, before the topic log will flush to disk.
  final pulumi.Input<String?>? segmentMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cleanupPolicy': ?cleanupPolicy,
      'compressionType': ?compressionType,
      'deleteRetentionMs': ?deleteRetentionMs,
      'fileDeleteDelayMs': ?fileDeleteDelayMs,
      'flushMessages': ?flushMessages,
      'flushMs': ?flushMs,
      'indexIntervalBytes': ?indexIntervalBytes,
      'maxCompactionLagMs': ?maxCompactionLagMs,
      'maxMessageBytes': ?maxMessageBytes,
      'messageDownConversionEnable': ?messageDownConversionEnable,
      'messageFormatVersion': ?messageFormatVersion,
      'messageTimestampDifferenceMaxMs': ?messageTimestampDifferenceMaxMs,
      'messageTimestampType': ?messageTimestampType,
      'minCleanableDirtyRatio': ?minCleanableDirtyRatio,
      'minCompactionLagMs': ?minCompactionLagMs,
      'minInsyncReplicas': ?minInsyncReplicas,
      'preallocate': ?preallocate,
      'retentionBytes': ?retentionBytes,
      'retentionMs': ?retentionMs,
      'segmentBytes': ?segmentBytes,
      'segmentIndexBytes': ?segmentIndexBytes,
      'segmentJitterMs': ?segmentJitterMs,
      'segmentMs': ?segmentMs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cleanupPolicy: pulumi.decodeOptionalInput(
        map['cleanupPolicy'],
        pulumi.decodeString,
      ),
      compressionType: pulumi.decodeOptionalInput(
        map['compressionType'],
        pulumi.decodeString,
      ),
      deleteRetentionMs: pulumi.decodeOptionalInput(
        map['deleteRetentionMs'],
        pulumi.decodeString,
      ),
      fileDeleteDelayMs: pulumi.decodeOptionalInput(
        map['fileDeleteDelayMs'],
        pulumi.decodeString,
      ),
      flushMessages: pulumi.decodeOptionalInput(
        map['flushMessages'],
        pulumi.decodeString,
      ),
      flushMs: pulumi.decodeOptionalInput(map['flushMs'], pulumi.decodeString),
      indexIntervalBytes: pulumi.decodeOptionalInput(
        map['indexIntervalBytes'],
        pulumi.decodeString,
      ),
      maxCompactionLagMs: pulumi.decodeOptionalInput(
        map['maxCompactionLagMs'],
        pulumi.decodeString,
      ),
      maxMessageBytes: pulumi.decodeOptionalInput(
        map['maxMessageBytes'],
        pulumi.decodeString,
      ),
      messageDownConversionEnable: pulumi.decodeOptionalInput(
        map['messageDownConversionEnable'],
        pulumi.decodeBool,
      ),
      messageFormatVersion: pulumi.decodeOptionalInput(
        map['messageFormatVersion'],
        pulumi.decodeString,
      ),
      messageTimestampDifferenceMaxMs: pulumi.decodeOptionalInput(
        map['messageTimestampDifferenceMaxMs'],
        pulumi.decodeString,
      ),
      messageTimestampType: pulumi.decodeOptionalInput(
        map['messageTimestampType'],
        pulumi.decodeString,
      ),
      minCleanableDirtyRatio: pulumi.decodeOptionalInput(
        map['minCleanableDirtyRatio'],
        pulumi.decodeNumber,
      ),
      minCompactionLagMs: pulumi.decodeOptionalInput(
        map['minCompactionLagMs'],
        pulumi.decodeString,
      ),
      minInsyncReplicas: pulumi.decodeOptionalInput(
        map['minInsyncReplicas'],
        pulumi.decodeInt,
      ),
      preallocate: pulumi.decodeOptionalInput(
        map['preallocate'],
        pulumi.decodeBool,
      ),
      retentionBytes: pulumi.decodeOptionalInput(
        map['retentionBytes'],
        pulumi.decodeString,
      ),
      retentionMs: pulumi.decodeOptionalInput(
        map['retentionMs'],
        pulumi.decodeString,
      ),
      segmentBytes: pulumi.decodeOptionalInput(
        map['segmentBytes'],
        pulumi.decodeString,
      ),
      segmentIndexBytes: pulumi.decodeOptionalInput(
        map['segmentIndexBytes'],
        pulumi.decodeString,
      ),
      segmentJitterMs: pulumi.decodeOptionalInput(
        map['segmentJitterMs'],
        pulumi.decodeString,
      ),
      segmentMs: pulumi.decodeOptionalInput(
        map['segmentMs'],
        pulumi.decodeString,
      ),
    );
  }
}
