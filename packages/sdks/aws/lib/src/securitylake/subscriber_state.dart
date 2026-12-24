// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscriber_source.dart';
import 'subscriber_subscriber_identity.dart';
import 'subscriber_timeouts.dart';

/// Input properties used for looking up and filtering Subscriber resources.
class const SubscriberState({
  /// The Amazon S3 or Lake Formation access type.
  final pulumi.Input<String?>? accessType,

  /// The ARN of the subscriber.
  final pulumi.Input<String?>? arn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN which uniquely defines the AWS RAM resource share. Before accepting the RAM resource share invitation, you can view details related to the RAM resource share.
  final pulumi.Input<String?>? resourceShareArn,

  /// The name of the resource share.
  final pulumi.Input<String?>? resourceShareName,

  /// The ARN of the IAM role to be used by the entity putting logs into your custom source partition.
  final pulumi.Input<String?>? roleArn,

  /// The ARN for the Amazon Security Lake Amazon S3 bucket.
  final pulumi.Input<String?>? s3BucketArn,

  /// The supported AWS services from which logs and events are collected. Security Lake supports log and event collection for natively supported AWS services. See `source` Blocks below.
  final pulumi.Input<List<SubscriberSource>?>? sources,

  /// The description for your subscriber account in Security Lake.
  final pulumi.Input<String?>? subscriberDescription,

  /// The subscriber endpoint to which exception messages are posted.
  final pulumi.Input<String?>? subscriberEndpoint,

  /// The AWS identity used to access your data. See `subscriberIdentity` Block below.
  final pulumi.Input<SubscriberSubscriberIdentity?>? subscriberIdentity,

  /// The name of your Security Lake subscriber account.
  final pulumi.Input<String?>? subscriberName,

  /// The subscriber status of the Amazon Security Lake subscriber account.
  final pulumi.Input<String?>? subscriberStatus,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<SubscriberTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessType': ?accessType,
      'arn': ?arn,
      'region': ?region,
      'resourceShareArn': ?resourceShareArn,
      'resourceShareName': ?resourceShareName,
      'roleArn': ?roleArn,
      's3BucketArn': ?s3BucketArn,
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriberSource>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<SubscriberSource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'subscriberDescription': ?subscriberDescription,
      'subscriberEndpoint': ?subscriberEndpoint,
      'subscriberIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriberSubscriberIdentity,
            Map<String, dynamic>
          >(subscriberIdentity, (value) => value.toMap()),
      'subscriberName': ?subscriberName,
      'subscriberStatus': ?subscriberStatus,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriberTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessType: pulumi.decodeOptionalInput(
        map['accessType'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceShareArn: pulumi.decodeOptionalInput(
        map['resourceShareArn'],
        pulumi.decodeString,
      ),
      resourceShareName: pulumi.decodeOptionalInput(
        map['resourceShareName'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      s3BucketArn: pulumi.decodeOptionalInput(
        map['s3BucketArn'],
        pulumi.decodeString,
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(value, SubscriberSource.fromMap),
      ),
      subscriberDescription: pulumi.decodeOptionalInput(
        map['subscriberDescription'],
        pulumi.decodeString,
      ),
      subscriberEndpoint: pulumi.decodeOptionalInput(
        map['subscriberEndpoint'],
        pulumi.decodeString,
      ),
      subscriberIdentity: pulumi.decodeOptionalObjectInput(
        map['subscriberIdentity'],
        SubscriberSubscriberIdentity.fromMap,
      ),
      subscriberName: pulumi.decodeOptionalInput(
        map['subscriberName'],
        pulumi.decodeString,
      ),
      subscriberStatus: pulumi.decodeOptionalInput(
        map['subscriberStatus'],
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
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        SubscriberTimeouts.fromMap,
      ),
    );
  }
}
