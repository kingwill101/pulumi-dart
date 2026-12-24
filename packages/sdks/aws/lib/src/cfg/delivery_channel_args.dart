// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_channel_snapshot_delivery_properties.dart';

/// {@template pulumi_cfg_delivery_channel_delivery_channel_args_doc}
/// The set of arguments for DeliveryChannel.
/// {@endtemplate}
/// {@macro pulumi_cfg_delivery_channel_delivery_channel_args_doc}
class const DeliveryChannelArgs({
  /// The name of the delivery channel. Defaults to `default`. Changing it recreates the resource.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the S3 bucket used to store the configuration history.
  required final pulumi.Input<String> s3BucketName,

  /// The prefix for the specified S3 bucket.
  final pulumi.Input<String?>? s3KeyPrefix,

  /// The ARN of the AWS KMS key used to encrypt objects delivered by AWS Config. Must belong to the same Region as the destination S3 bucket.
  final pulumi.Input<String?>? s3KmsKeyArn,

  /// Options for how AWS Config delivers configuration snapshots. See below
  final pulumi.Input<DeliveryChannelSnapshotDeliveryProperties?>?
  snapshotDeliveryProperties,

  /// The ARN of the SNS topic that AWS Config delivers notifications to.
  final pulumi.Input<String?>? snsTopicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'region': ?region,
      's3BucketName': s3BucketName,
      's3KeyPrefix': ?s3KeyPrefix,
      's3KmsKeyArn': ?s3KmsKeyArn,
      'snapshotDeliveryProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryChannelSnapshotDeliveryProperties,
            Map<String, dynamic>
          >(snapshotDeliveryProperties, (value) => value.toMap()),
      'snsTopicArn': ?snsTopicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3BucketName: pulumi.decodeInput(
        map['s3BucketName'],
        pulumi.decodeString,
      ),
      s3KeyPrefix: pulumi.decodeOptionalInput(
        map['s3KeyPrefix'],
        pulumi.decodeString,
      ),
      s3KmsKeyArn: pulumi.decodeOptionalInput(
        map['s3KmsKeyArn'],
        pulumi.decodeString,
      ),
      snapshotDeliveryProperties: pulumi.decodeOptionalObjectInput(
        map['snapshotDeliveryProperties'],
        DeliveryChannelSnapshotDeliveryProperties.fromMap,
      ),
      snsTopicArn: pulumi.decodeOptionalInput(
        map['snsTopicArn'],
        pulumi.decodeString,
      ),
    );
  }
}
