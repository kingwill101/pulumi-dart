// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_database_kafka_config_database_kafka_config_args_doc}
/// The set of arguments for DatabaseKafkaConfig.
/// {@endtemplate}
/// {@macro pulumi_index_database_kafka_config_database_kafka_config_args_doc}
class const DatabaseKafkaConfigArgs({
  /// Enable auto creation of topics.
  final pulumi.Input<bool?>? autoCreateTopicsEnable,

  /// The ID of the target Kafka cluster.
  required final pulumi.Input<String> clusterId,

  /// The amount of time, in milliseconds, the group coordinator will wait for more consumers to join a new group before performing the first rebalance. A longer delay means potentially fewer rebalances, but increases the time until processing begins. The default value for this is 3 seconds. During development and testing it might be desirable to set this to 0 in order to not delay test execution time.
  final pulumi.Input<int?>? groupInitialRebalanceDelayMs,

  /// The maximum allowed session timeout for registered consumers. Longer timeouts give consumers more time to process messages in between heartbeats at the cost of a longer time to detect failures.
  final pulumi.Input<int?>? groupMaxSessionTimeoutMs,

  /// The minimum allowed session timeout for registered consumers. Longer timeouts give consumers more time to process messages in between heartbeats at the cost of a longer time to detect failures.
  final pulumi.Input<int?>? groupMinSessionTimeoutMs,

  /// How long are delete records retained?
  final pulumi.Input<int?>? logCleanerDeleteRetentionMs,

  /// The minimum time a message will remain uncompacted in the log. Only applicable for logs that are being compacted.
  final pulumi.Input<String?>? logCleanerMinCompactionLagMs,

  /// The maximum time in ms that a message in any topic is kept in memory before flushed to disk. If not set, the value in log.flush.scheduler.interval.ms is used.
  final pulumi.Input<String?>? logFlushIntervalMs,

  /// The interval with which Kafka adds an entry to the offset index.
  final pulumi.Input<int?>? logIndexIntervalBytes,

  /// This configuration controls whether down-conversion of message formats is enabled to satisfy consume requests.
  final pulumi.Input<bool?>? logMessageDownconversionEnable,

  /// The maximum difference allowed between the timestamp when a broker receives a message and the timestamp specified in the message.
  final pulumi.Input<String?>? logMessageTimestampDifferenceMaxMs,

  /// Controls whether to preallocate a file when creating a new segment.
  final pulumi.Input<bool?>? logPreallocate,

  /// The maximum size of the log before deleting messages.
  final pulumi.Input<String?>? logRetentionBytes,

  /// The number of hours to keep a log file before deleting it.
  final pulumi.Input<int?>? logRetentionHours,

  /// The number of milliseconds to keep a log file before deleting it (in milliseconds), If not set, the value in log.retention.minutes is used. If set to -1, no time limit is applied.
  final pulumi.Input<String?>? logRetentionMs,

  /// The maximum jitter to subtract from logRollTimeMillis (in milliseconds). If not set, the value in log.roll.jitter.hours is used.
  final pulumi.Input<String?>? logRollJitterMs,

  /// The amount of time to wait before deleting a file from the filesystem.
  final pulumi.Input<int?>? logSegmentDeleteDelayMs,

  /// The maximum size of message that the server can receive.
  final pulumi.Input<int?>? messageMaxBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoCreateTopicsEnable': ?autoCreateTopicsEnable,
      'clusterId': clusterId,
      'groupInitialRebalanceDelayMs': ?groupInitialRebalanceDelayMs,
      'groupMaxSessionTimeoutMs': ?groupMaxSessionTimeoutMs,
      'groupMinSessionTimeoutMs': ?groupMinSessionTimeoutMs,
      'logCleanerDeleteRetentionMs': ?logCleanerDeleteRetentionMs,
      'logCleanerMinCompactionLagMs': ?logCleanerMinCompactionLagMs,
      'logFlushIntervalMs': ?logFlushIntervalMs,
      'logIndexIntervalBytes': ?logIndexIntervalBytes,
      'logMessageDownconversionEnable': ?logMessageDownconversionEnable,
      'logMessageTimestampDifferenceMaxMs': ?logMessageTimestampDifferenceMaxMs,
      'logPreallocate': ?logPreallocate,
      'logRetentionBytes': ?logRetentionBytes,
      'logRetentionHours': ?logRetentionHours,
      'logRetentionMs': ?logRetentionMs,
      'logRollJitterMs': ?logRollJitterMs,
      'logSegmentDeleteDelayMs': ?logSegmentDeleteDelayMs,
      'messageMaxBytes': ?messageMaxBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoCreateTopicsEnable: pulumi.decodeOptionalInput(
        map['autoCreateTopicsEnable'],
        pulumi.decodeBool,
      ),
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      groupInitialRebalanceDelayMs: pulumi.decodeOptionalInput(
        map['groupInitialRebalanceDelayMs'],
        pulumi.decodeInt,
      ),
      groupMaxSessionTimeoutMs: pulumi.decodeOptionalInput(
        map['groupMaxSessionTimeoutMs'],
        pulumi.decodeInt,
      ),
      groupMinSessionTimeoutMs: pulumi.decodeOptionalInput(
        map['groupMinSessionTimeoutMs'],
        pulumi.decodeInt,
      ),
      logCleanerDeleteRetentionMs: pulumi.decodeOptionalInput(
        map['logCleanerDeleteRetentionMs'],
        pulumi.decodeInt,
      ),
      logCleanerMinCompactionLagMs: pulumi.decodeOptionalInput(
        map['logCleanerMinCompactionLagMs'],
        pulumi.decodeString,
      ),
      logFlushIntervalMs: pulumi.decodeOptionalInput(
        map['logFlushIntervalMs'],
        pulumi.decodeString,
      ),
      logIndexIntervalBytes: pulumi.decodeOptionalInput(
        map['logIndexIntervalBytes'],
        pulumi.decodeInt,
      ),
      logMessageDownconversionEnable: pulumi.decodeOptionalInput(
        map['logMessageDownconversionEnable'],
        pulumi.decodeBool,
      ),
      logMessageTimestampDifferenceMaxMs: pulumi.decodeOptionalInput(
        map['logMessageTimestampDifferenceMaxMs'],
        pulumi.decodeString,
      ),
      logPreallocate: pulumi.decodeOptionalInput(
        map['logPreallocate'],
        pulumi.decodeBool,
      ),
      logRetentionBytes: pulumi.decodeOptionalInput(
        map['logRetentionBytes'],
        pulumi.decodeString,
      ),
      logRetentionHours: pulumi.decodeOptionalInput(
        map['logRetentionHours'],
        pulumi.decodeInt,
      ),
      logRetentionMs: pulumi.decodeOptionalInput(
        map['logRetentionMs'],
        pulumi.decodeString,
      ),
      logRollJitterMs: pulumi.decodeOptionalInput(
        map['logRollJitterMs'],
        pulumi.decodeString,
      ),
      logSegmentDeleteDelayMs: pulumi.decodeOptionalInput(
        map['logSegmentDeleteDelayMs'],
        pulumi.decodeInt,
      ),
      messageMaxBytes: pulumi.decodeOptionalInput(
        map['messageMaxBytes'],
        pulumi.decodeInt,
      ),
    );
  }
}
