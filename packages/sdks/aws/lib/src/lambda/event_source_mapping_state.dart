// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_source_mapping_amazon_managed_kafka_event_source_config.dart';
import 'event_source_mapping_destination_config.dart';
import 'event_source_mapping_document_db_event_source_config.dart';
import 'event_source_mapping_filter_criteria.dart';
import 'event_source_mapping_metrics_config.dart';
import 'event_source_mapping_provisioned_poller_config.dart';
import 'event_source_mapping_scaling_config.dart';
import 'event_source_mapping_self_managed_event_source.dart';
import 'event_source_mapping_self_managed_kafka_event_source_config.dart';
import 'event_source_mapping_source_access_configuration.dart';

/// Input properties used for looking up and filtering EventSourceMapping resources.
class const EventSourceMappingState({
  /// Additional configuration block for Amazon Managed Kafka sources. Incompatible with `selfManagedEventSource` and `selfManagedKafkaEventSourceConfig`. See below.
  final pulumi.Input<EventSourceMappingAmazonManagedKafkaEventSourceConfig?>?
  amazonManagedKafkaEventSourceConfig,

  /// Event source mapping ARN.
  final pulumi.Input<String?>? arn,

  /// Largest number of records that Lambda will retrieve from your event source at the time of invocation. Defaults to `100` for DynamoDB, Kinesis, MQ and MSK, `10` for SQS.
  final pulumi.Input<int?>? batchSize,

  /// Whether to split the batch in two and retry if the function returns an error. Only available for stream sources (DynamoDB and Kinesis). Defaults to `false`.
  final pulumi.Input<bool?>? bisectBatchOnFunctionError,

  /// Amazon SQS queue, Amazon SNS topic or Amazon S3 bucket (only available for Kafka sources) destination for failed records. Only available for stream sources (DynamoDB and Kinesis) and Kafka sources (Amazon MSK and Self-managed Apache Kafka). See below.
  final pulumi.Input<EventSourceMappingDestinationConfig?>? destinationConfig,

  /// Configuration settings for a DocumentDB event source. See below.
  final pulumi.Input<EventSourceMappingDocumentDbEventSourceConfig?>?
  documentDbEventSourceConfig,

  /// Whether the mapping is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Event source ARN - required for Kinesis stream, DynamoDB stream, SQS queue, MQ broker, MSK cluster or DocumentDB change stream. Incompatible with Self Managed Kafka source.
  final pulumi.Input<String?>? eventSourceArn,

  /// Criteria to use for [event filtering](https://docs.aws.amazon.com/lambda/latest/dg/invocation-eventfiltering.html) Kinesis stream, DynamoDB stream, SQS queue event sources. See below.
  final pulumi.Input<EventSourceMappingFilterCriteria?>? filterCriteria,

  /// ARN of the Lambda function the event source mapping is sending events to. (Note: this is a computed value that differs from `functionName` above.)
  final pulumi.Input<String?>? functionArn,

  /// Name or ARN of the Lambda function that will be subscribing to events.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? functionName,

  /// List of current response type enums applied to the event source mapping for [AWS Lambda checkpointing](https://docs.aws.amazon.com/lambda/latest/dg/with-ddb.html#services-ddb-batchfailurereporting). Only available for SQS and stream sources (DynamoDB and Kinesis). Valid values: `ReportBatchItemFailures`.
  final pulumi.Input<List<String>?>? functionResponseTypes,

  /// ARN of the KMS customer managed key that Lambda uses to encrypt your function's filter criteria.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Date this resource was last modified.
  final pulumi.Input<String?>? lastModified,

  /// Result of the last AWS Lambda invocation of your Lambda function.
  final pulumi.Input<String?>? lastProcessingResult,

  /// Maximum amount of time to gather records before invoking the function, in seconds (between 0 and 300). Records will continue to buffer until either `maximumBatchingWindowInSeconds` expires or `batchSize` has been met. For streaming event sources, defaults to as soon as records are available in the stream. Only available for stream sources (DynamoDB and Kinesis) and SQS standard queues.
  final pulumi.Input<int?>? maximumBatchingWindowInSeconds,

  /// Maximum age of a record that Lambda sends to a function for processing. Only available for stream sources (DynamoDB and Kinesis). Must be either -1 (forever, and the default value) or between 60 and 604800 (inclusive).
  final pulumi.Input<int?>? maximumRecordAgeInSeconds,

  /// Maximum number of times to retry when the function returns an error. Only available for stream sources (DynamoDB and Kinesis). Minimum and default of -1 (forever), maximum of 10000.
  final pulumi.Input<int?>? maximumRetryAttempts,

  /// CloudWatch metrics configuration of the event source. Only available for stream sources (DynamoDB and Kinesis) and SQS queues. See below.
  final pulumi.Input<EventSourceMappingMetricsConfig?>? metricsConfig,

  /// Number of batches to process from each shard concurrently. Only available for stream sources (DynamoDB and Kinesis). Minimum and default of 1, maximum of 10.
  final pulumi.Input<int?>? parallelizationFactor,

  /// Event poller configuration for the event source. Only valid for Amazon MSK or self-managed Apache Kafka sources. See below.
  final pulumi.Input<EventSourceMappingProvisionedPollerConfig?>?
  provisionedPollerConfig,

  /// Name of the Amazon MQ broker destination queue to consume. Only available for MQ sources. The list must contain exactly one queue name.
  final pulumi.Input<String?>? queues,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Scaling configuration of the event source. Only available for SQS queues. See below.
  final pulumi.Input<EventSourceMappingScalingConfig?>? scalingConfig,

  /// For Self Managed Kafka sources, the location of the self managed cluster. If set, configuration must also include `sourceAccessConfiguration`. See below.
  final pulumi.Input<EventSourceMappingSelfManagedEventSource?>?
  selfManagedEventSource,

  /// Additional configuration block for Self Managed Kafka sources. Incompatible with `eventSourceArn` and `amazonManagedKafkaEventSourceConfig`. See below.
  final pulumi.Input<EventSourceMappingSelfManagedKafkaEventSourceConfig?>?
  selfManagedKafkaEventSourceConfig,

  /// For Self Managed Kafka sources, the access configuration for the source. If set, configuration must also include `selfManagedEventSource`. See below.
  final pulumi.Input<List<EventSourceMappingSourceAccessConfiguration>?>?
  sourceAccessConfigurations,

  /// Position in the stream where AWS Lambda should start reading. Must be one of `AT_TIMESTAMP` (Kinesis only), `LATEST` or `TRIM_HORIZON` if getting events from Kinesis, DynamoDB, MSK or Self Managed Apache Kafka. Must not be provided if getting events from SQS. More information about these positions can be found in the [AWS DynamoDB Streams API Reference](https://docs.aws.amazon.com/amazondynamodb/latest/APIReference/API_streams_GetShardIterator.html) and [AWS Kinesis API Reference](https://docs.aws.amazon.com/kinesis/latest/APIReference/API_GetShardIterator.html#Kinesis-GetShardIterator-request-ShardIteratorType).
  final pulumi.Input<String?>? startingPosition,

  /// Timestamp in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8) of the data record which to start reading when using `startingPosition` set to `AT_TIMESTAMP`. If a record with this exact timestamp does not exist, the next later record is chosen. If the timestamp is older than the current trim horizon, the oldest available record is chosen.
  final pulumi.Input<String?>? startingPositionTimestamp,

  /// State of the event source mapping.
  final pulumi.Input<String?>? state,

  /// Reason the event source mapping is in its current state.
  final pulumi.Input<String?>? stateTransitionReason,

  /// Map of tags to assign to the object. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Name of the Kafka topics. Only available for MSK sources. A single topic name must be specified.
  final pulumi.Input<List<String>?>? topics,

  /// Duration in seconds of a processing window for [AWS Lambda streaming analytics](https://docs.aws.amazon.com/lambda/latest/dg/with-kinesis.html#services-kinesis-windows). The range is between 1 second up to 900 seconds. Only available for stream sources (DynamoDB and Kinesis).
  final pulumi.Input<int?>? tumblingWindowInSeconds,

  /// Whether to apply resource level timeout values while retrying eventually consistent API operations. By default the provider uses a 10 minute timeout to allow for propagation in the Lambda service. When set to `true`, this default value is replaced with the configurable resource timeouts. Increased timeout values may be useful in highly active accounts, or regions where propagation delays are inconsistent.
  final pulumi.Input<bool?>? useResourceTimeoutForPropagation,

  /// UUID of the created event source mapping.
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amazonManagedKafkaEventSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EventSourceMappingAmazonManagedKafkaEventSourceConfig,
            Map<String, dynamic>
          >(amazonManagedKafkaEventSourceConfig, (value) => value.toMap()),
      'arn': ?arn,
      'batchSize': ?batchSize,
      'bisectBatchOnFunctionError': ?bisectBatchOnFunctionError,
      'destinationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EventSourceMappingDestinationConfig,
            Map<String, dynamic>
          >(destinationConfig, (value) => value.toMap()),
      'documentDbEventSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EventSourceMappingDocumentDbEventSourceConfig,
            Map<String, dynamic>
          >(documentDbEventSourceConfig, (value) => value.toMap()),
      'enabled': ?enabled,
      'eventSourceArn': ?eventSourceArn,
      'filterCriteria':
          ?pulumi.Input.mapOptionalInputValue<
            EventSourceMappingFilterCriteria,
            Map<String, dynamic>
          >(filterCriteria, (value) => value.toMap()),
      'functionArn': ?functionArn,
      'functionName': ?functionName,
      'functionResponseTypes': ?functionResponseTypes,
      'kmsKeyArn': ?kmsKeyArn,
      'lastModified': ?lastModified,
      'lastProcessingResult': ?lastProcessingResult,
      'maximumBatchingWindowInSeconds': ?maximumBatchingWindowInSeconds,
      'maximumRecordAgeInSeconds': ?maximumRecordAgeInSeconds,
      'maximumRetryAttempts': ?maximumRetryAttempts,
      'metricsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EventSourceMappingMetricsConfig,
            Map<String, dynamic>
          >(metricsConfig, (value) => value.toMap()),
      'parallelizationFactor': ?parallelizationFactor,
      'provisionedPollerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EventSourceMappingProvisionedPollerConfig,
            Map<String, dynamic>
          >(provisionedPollerConfig, (value) => value.toMap()),
      'queues': ?queues,
      'region': ?region,
      'scalingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EventSourceMappingScalingConfig,
            Map<String, dynamic>
          >(scalingConfig, (value) => value.toMap()),
      'selfManagedEventSource':
          ?pulumi.Input.mapOptionalInputValue<
            EventSourceMappingSelfManagedEventSource,
            Map<String, dynamic>
          >(selfManagedEventSource, (value) => value.toMap()),
      'selfManagedKafkaEventSourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EventSourceMappingSelfManagedKafkaEventSourceConfig,
            Map<String, dynamic>
          >(selfManagedKafkaEventSourceConfig, (value) => value.toMap()),
      'sourceAccessConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventSourceMappingSourceAccessConfiguration>,
            List<Map<String, dynamic>>
          >(
            sourceAccessConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  EventSourceMappingSourceAccessConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startingPosition': ?startingPosition,
      'startingPositionTimestamp': ?startingPositionTimestamp,
      'state': ?state,
      'stateTransitionReason': ?stateTransitionReason,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'topics': ?topics,
      'tumblingWindowInSeconds': ?tumblingWindowInSeconds,
      'useResourceTimeoutForPropagation': ?useResourceTimeoutForPropagation,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amazonManagedKafkaEventSourceConfig: pulumi.decodeOptionalObjectInput(
        map['amazonManagedKafkaEventSourceConfig'],
        EventSourceMappingAmazonManagedKafkaEventSourceConfig.fromMap,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      batchSize: pulumi.decodeOptionalInput(map['batchSize'], pulumi.decodeInt),
      bisectBatchOnFunctionError: pulumi.decodeOptionalInput(
        map['bisectBatchOnFunctionError'],
        pulumi.decodeBool,
      ),
      destinationConfig: pulumi.decodeOptionalObjectInput(
        map['destinationConfig'],
        EventSourceMappingDestinationConfig.fromMap,
      ),
      documentDbEventSourceConfig: pulumi.decodeOptionalObjectInput(
        map['documentDbEventSourceConfig'],
        EventSourceMappingDocumentDbEventSourceConfig.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      eventSourceArn: pulumi.decodeOptionalInput(
        map['eventSourceArn'],
        pulumi.decodeString,
      ),
      filterCriteria: pulumi.decodeOptionalObjectInput(
        map['filterCriteria'],
        EventSourceMappingFilterCriteria.fromMap,
      ),
      functionArn: pulumi.decodeOptionalInput(
        map['functionArn'],
        pulumi.decodeString,
      ),
      functionName: pulumi.decodeOptionalInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      functionResponseTypes: pulumi.decodeOptionalInput(
        map['functionResponseTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      lastProcessingResult: pulumi.decodeOptionalInput(
        map['lastProcessingResult'],
        pulumi.decodeString,
      ),
      maximumBatchingWindowInSeconds: pulumi.decodeOptionalInput(
        map['maximumBatchingWindowInSeconds'],
        pulumi.decodeInt,
      ),
      maximumRecordAgeInSeconds: pulumi.decodeOptionalInput(
        map['maximumRecordAgeInSeconds'],
        pulumi.decodeInt,
      ),
      maximumRetryAttempts: pulumi.decodeOptionalInput(
        map['maximumRetryAttempts'],
        pulumi.decodeInt,
      ),
      metricsConfig: pulumi.decodeOptionalObjectInput(
        map['metricsConfig'],
        EventSourceMappingMetricsConfig.fromMap,
      ),
      parallelizationFactor: pulumi.decodeOptionalInput(
        map['parallelizationFactor'],
        pulumi.decodeInt,
      ),
      provisionedPollerConfig: pulumi.decodeOptionalObjectInput(
        map['provisionedPollerConfig'],
        EventSourceMappingProvisionedPollerConfig.fromMap,
      ),
      queues: pulumi.decodeOptionalInput(map['queues'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scalingConfig: pulumi.decodeOptionalObjectInput(
        map['scalingConfig'],
        EventSourceMappingScalingConfig.fromMap,
      ),
      selfManagedEventSource: pulumi.decodeOptionalObjectInput(
        map['selfManagedEventSource'],
        EventSourceMappingSelfManagedEventSource.fromMap,
      ),
      selfManagedKafkaEventSourceConfig: pulumi.decodeOptionalObjectInput(
        map['selfManagedKafkaEventSourceConfig'],
        EventSourceMappingSelfManagedKafkaEventSourceConfig.fromMap,
      ),
      sourceAccessConfigurations: pulumi.decodeOptionalInput(
        map['sourceAccessConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          EventSourceMappingSourceAccessConfiguration.fromMap,
        ),
      ),
      startingPosition: pulumi.decodeOptionalInput(
        map['startingPosition'],
        pulumi.decodeString,
      ),
      startingPositionTimestamp: pulumi.decodeOptionalInput(
        map['startingPositionTimestamp'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stateTransitionReason: pulumi.decodeOptionalInput(
        map['stateTransitionReason'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topics: pulumi.decodeOptionalInput(
        map['topics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tumblingWindowInSeconds: pulumi.decodeOptionalInput(
        map['tumblingWindowInSeconds'],
        pulumi.decodeInt,
      ),
      useResourceTimeoutForPropagation: pulumi.decodeOptionalInput(
        map['useResourceTimeoutForPropagation'],
        pulumi.decodeBool,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
