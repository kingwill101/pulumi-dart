// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_s3_destination_dead_letter_queue_s3.dart';
import 'channel_s3_destination_storage.dart';

class const ChannelS3Destination({
  /// Maximum time, in seconds, that records buffer in MSK before being flushed to the destination. Valid values are between `300` and `900`. Defaults to `600`. Can be updated in place without recreating the channel.
  final pulumi.Input<int?>? dataFreshnessInSeconds,

  /// Amazon S3 bucket and prefix where MSK writes records that fail to deliver. See `deadLetterQueueS3` Block below.
  required final pulumi.Input<ChannelS3DestinationDeadLetterQueueS3>
  deadLetterQueueS3,

  /// ARN of the IAM role that MSK assumes to write to the destination Amazon S3 bucket and the dead-letter bucket.
  required final pulumi.Input<String> serviceExecutionRoleArn,

  /// Amazon S3 bucket, prefix, and storage class for delivered records. See `storage` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<ChannelS3DestinationStorage> storage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataFreshnessInSeconds': ?dataFreshnessInSeconds,
      'deadLetterQueueS3':
          pulumi.Input.mapInputValue<
            ChannelS3DestinationDeadLetterQueueS3,
            Map<String, dynamic>
          >(deadLetterQueueS3, (value) => value.toMap()),
      'serviceExecutionRoleArn': serviceExecutionRoleArn,
      'storage':
          pulumi.Input.mapInputValue<
            ChannelS3DestinationStorage,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFreshnessInSeconds: pulumi.decodeOptionalInput(
        map['dataFreshnessInSeconds'],
        pulumi.decodeInt,
      ),
      deadLetterQueueS3: pulumi.decodeObjectInput(
        map['deadLetterQueueS3'],
        ChannelS3DestinationDeadLetterQueueS3.fromMap,
      ),
      serviceExecutionRoleArn: pulumi.decodeInput(
        map['serviceExecutionRoleArn'],
        pulumi.decodeString,
      ),
      storage: pulumi.decodeObjectInput(
        map['storage'],
        ChannelS3DestinationStorage.fromMap,
      ),
    );
  }
}
