// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_stream_stream_mode_detail.dart';
import 'get_stream_warm_throughput.dart';

/// Result data returned by getStream.
class const GetStreamResult({
  /// ARN of the Kinesis Stream (same as `id`).
  final String? arn,

  /// List of shard IDs in the CLOSED state. See [Shard State](https://docs.aws.amazon.com/streams/latest/dev/kinesis-using-sdk-java-after-resharding.html#kinesis-using-sdk-java-resharding-data-routing) for more.
  final List<String>? closedShards,

  /// Approximate UNIX timestamp that the stream was created.
  final int? creationTimestamp,

  /// Encryption type used.
  final String? encryptionType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Identifier for the customer-managed KMS key to use for encryption. This can be a Key ID (UUID), a Key ARN, an Alias Name (prefixed with `alias/`), or an Alias ARN.
  final String? kmsKeyId,

  /// Maximum size for a single data record in KiB.
  final int? maxRecordSizeInKib,
  final String? name,

  /// List of shard IDs in the OPEN state. See [Shard State](https://docs.aws.amazon.com/streams/latest/dev/kinesis-using-sdk-java-after-resharding.html#kinesis-using-sdk-java-resharding-data-routing) for more.
  final List<String>? openShards,
  final String? region,

  /// Length of time (in hours) data records are accessible after they are added to the stream.
  final int? retentionPeriod,

  /// List of shard-level CloudWatch metrics which are enabled for the stream. See [Monitoring with CloudWatch](https://docs.aws.amazon.com/streams/latest/dev/monitoring-with-cloudwatch.html) for more.
  final List<String>? shardLevelMetrics,

  /// Current status of the stream. The stream status is one of CREATING, DELETING, ACTIVE, or UPDATING.
  final String? status,

  /// [Capacity mode](https://docs.aws.amazon.com/streams/latest/dev/how-do-i-size-a-stream.html) of the data stream. Detailed below.
  final List<GetStreamStreamModeDetail>? streamModeDetails,

  /// Map of tags to assigned to the stream.
  final Map<String, String>? tags,

  /// Warm throughput in MB/s for the stream. Detailed below.
  final List<GetStreamWarmThroughput>? warmThroughputs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'closedShards': ?closedShards,
      'creationTimestamp': ?creationTimestamp,
      'encryptionType': ?encryptionType,
      'id': ?id,
      'kmsKeyId': ?kmsKeyId,
      'maxRecordSizeInKib': ?maxRecordSizeInKib,
      'name': ?name,
      'openShards': ?openShards,
      'region': ?region,
      'retentionPeriod': ?retentionPeriod,
      'shardLevelMetrics': ?shardLevelMetrics,
      'status': ?status,
      'streamModeDetails': ?switch (streamModeDetails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetStreamStreamModeDetail,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'warmThroughputs': ?switch (warmThroughputs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetStreamWarmThroughput,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      closedShards: pulumi.decodeOptional(
        map['closedShards'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeInt,
      ),
      encryptionType: pulumi.decodeOptional(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      maxRecordSizeInKib: pulumi.decodeOptional(
        map['maxRecordSizeInKib'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      openShards: pulumi.decodeOptional(
        map['openShards'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      retentionPeriod: pulumi.decodeOptional(
        map['retentionPeriod'],
        pulumi.decodeInt,
      ),
      shardLevelMetrics: pulumi.decodeOptional(
        map['shardLevelMetrics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      streamModeDetails: pulumi.decodeOptional(
        map['streamModeDetails'],
        (value) =>
            pulumi.decodeObjectList(value, GetStreamStreamModeDetail.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      warmThroughputs: pulumi.decodeOptional(
        map['warmThroughputs'],
        (value) =>
            pulumi.decodeObjectList(value, GetStreamWarmThroughput.fromMap),
      ),
    );
  }
}
