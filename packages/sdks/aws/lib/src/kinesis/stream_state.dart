// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_stream_mode_details.dart';

/// Input properties used for looking up and filtering Stream resources.
class const StreamState({
  /// ARN specifying the stream (same as `id`).
  final pulumi.Input<String?>? arn,

  /// Encryption type to use. The only acceptable values are `NONE` or `KMS`. The default value is `NONE`.
  final pulumi.Input<String?>? encryptionType,

  /// Whether to deregister all registered consumers from the stream so that the stream can be destroyed without error. The default value is `false`.
  final pulumi.Input<bool?>? enforceConsumerDeletion,

  /// Identifier for the customer-managed KMS key to use for encryption. This can be a Key ID (UUID), a Key ARN, an Alias Name (prefixed with `alias/`), or an Alias ARN. You can also use a master key owned by Kinesis Data Streams by specifying the alias `aws/kinesis`.
  final pulumi.Input<String?>? kmsKeyId,

  /// Maximum size for a single data record in KiB. The minimum value is 1024. The maximum value is 10240.
  final pulumi.Input<int?>? maxRecordSizeInKib,

  /// Name to identify the stream. This is unique to the AWS account and region the Stream is created in.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Length of time data records are accessible after they are added to the stream. The maximum value of a stream's retention period is 8760 hours. Minimum value is 24. Default is 24.
  final pulumi.Input<int?>? retentionPeriod,

  /// Number of shards that the stream will use. If the `streamMode` is `PROVISIONED`, this field is required. Amazon has guidelines for specifying the Stream size that should be referenced when creating a Kinesis stream. See [Amazon Kinesis Streams](https://docs.aws.amazon.com/kinesis/latest/dev/amazon-kinesis-streams.html) for more.
  final pulumi.Input<int?>? shardCount,

  /// List of shard-level CloudWatch metrics which can be enabled for the stream. See [Monitoring with CloudWatch](https://docs.aws.amazon.com/streams/latest/dev/monitoring-with-cloudwatch.html) for more. Note that the value ALL should not be used; instead you should provide an explicit list of metrics you wish to enable.
  final pulumi.Input<List<String>?>? shardLevelMetrics,

  /// [Capacity mode](https://docs.aws.amazon.com/streams/latest/dev/how-do-i-size-a-stream.html) of the data stream. Detailed below.
  final pulumi.Input<StreamStreamModeDetails?>? streamModeDetails,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Target warm throughput in MB/s that the stream should be scaled to handle.
  final pulumi.Input<int?>? warmThroughputMibPs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'encryptionType': ?encryptionType,
      'enforceConsumerDeletion': ?enforceConsumerDeletion,
      'kmsKeyId': ?kmsKeyId,
      'maxRecordSizeInKib': ?maxRecordSizeInKib,
      'name': ?name,
      'region': ?region,
      'retentionPeriod': ?retentionPeriod,
      'shardCount': ?shardCount,
      'shardLevelMetrics': ?shardLevelMetrics,
      'streamModeDetails':
          ?pulumi.Input.mapOptionalInputValue<
            StreamStreamModeDetails,
            Map<String, dynamic>
          >(streamModeDetails, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'warmThroughputMibPs': ?warmThroughputMibPs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      encryptionType: pulumi.decodeOptionalInput(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      enforceConsumerDeletion: pulumi.decodeOptionalInput(
        map['enforceConsumerDeletion'],
        pulumi.decodeBool,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      maxRecordSizeInKib: pulumi.decodeOptionalInput(
        map['maxRecordSizeInKib'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retentionPeriod: pulumi.decodeOptionalInput(
        map['retentionPeriod'],
        pulumi.decodeInt,
      ),
      shardCount: pulumi.decodeOptionalInput(
        map['shardCount'],
        pulumi.decodeInt,
      ),
      shardLevelMetrics: pulumi.decodeOptionalInput(
        map['shardLevelMetrics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      streamModeDetails: pulumi.decodeOptionalObjectInput(
        map['streamModeDetails'],
        StreamStreamModeDetails.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      warmThroughputMibPs: pulumi.decodeOptionalInput(
        map['warmThroughputMibPs'],
        pulumi.decodeInt,
      ),
    );
  }
}
