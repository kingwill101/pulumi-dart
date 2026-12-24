// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Topic resources.
class const TopicState({
  /// IAM role for failure feedback
  final pulumi.Input<String?>? applicationFailureFeedbackRoleArn,

  /// The IAM role permitted to receive success feedback for this topic
  final pulumi.Input<String?>? applicationSuccessFeedbackRoleArn,

  /// Percentage of success to sample
  final pulumi.Input<int?>? applicationSuccessFeedbackSampleRate,

  /// The message archive policy for FIFO topics. More details in the [AWS documentation](https://docs.aws.amazon.com/sns/latest/dg/message-archiving-and-replay-topic-owner.html).
  final pulumi.Input<String?>? archivePolicy,

  /// The ARN of the SNS topic, as a more obvious property (clone of `id`)
  final pulumi.Input<String?>? arn,

  /// The oldest timestamp at which a FIFO topic subscriber can start a replay.
  final pulumi.Input<String?>? beginningArchiveTime,

  /// Enables content-based deduplication for FIFO topics. For more information, see the [related documentation](https://docs.aws.amazon.com/sns/latest/dg/fifo-message-dedup.html)
  final pulumi.Input<bool?>? contentBasedDeduplication,

  /// The SNS delivery policy. More details in the [AWS documentation](https://docs.aws.amazon.com/sns/latest/dg/DeliveryPolicies.html).
  final pulumi.Input<String?>? deliveryPolicy,

  /// The display name for the topic
  final pulumi.Input<String?>? displayName,

  /// Enables higher throughput for FIFO topics by adjusting the scope of deduplication. This attribute has two possible values, `Topic` and `MessageGroup`. For more information, see the [related documentation](https://docs.aws.amazon.com/sns/latest/dg/fifo-high-throughput.html#enable-high-throughput-on-fifo-topic).
  final pulumi.Input<String?>? fifoThroughputScope,

  /// Boolean indicating whether or not to create a FIFO (first-in-first-out) topic. FIFO topics can't deliver messages to customer managed endpoints, such as email addresses, mobile apps, SMS, or HTTP(S) endpoints. These endpoint types aren't guaranteed to preserve strict message ordering. Default is `false`.
  final pulumi.Input<bool?>? fifoTopic,

  /// IAM role for failure feedback
  final pulumi.Input<String?>? firehoseFailureFeedbackRoleArn,

  /// The IAM role permitted to receive success feedback for this topic
  final pulumi.Input<String?>? firehoseSuccessFeedbackRoleArn,

  /// Percentage of success to sample
  final pulumi.Input<int?>? firehoseSuccessFeedbackSampleRate,

  /// IAM role for failure feedback
  final pulumi.Input<String?>? httpFailureFeedbackRoleArn,

  /// The IAM role permitted to receive success feedback for this topic
  final pulumi.Input<String?>? httpSuccessFeedbackRoleArn,

  /// Percentage of success to sample
  final pulumi.Input<int?>? httpSuccessFeedbackSampleRate,

  /// The ID of an AWS-managed customer master key (CMK) for Amazon SNS or a custom CMK. For more information, see [Key Terms](https://docs.aws.amazon.com/sns/latest/dg/sns-server-side-encryption.html#sse-key-terms)
  final pulumi.Input<String?>? kmsMasterKeyId,

  /// IAM role for failure feedback
  final pulumi.Input<String?>? lambdaFailureFeedbackRoleArn,

  /// The IAM role permitted to receive success feedback for this topic
  final pulumi.Input<String?>? lambdaSuccessFeedbackRoleArn,

  /// Percentage of success to sample
  final pulumi.Input<int?>? lambdaSuccessFeedbackSampleRate,

  /// The maximum size, in bytes, of a message that can be published to the topic. Valid values are `1024` to `1048576` (1 MiB). The default is `262144` (256 KiB). A topic with a `maximumMessageSize` above 256 KiB must have 100 or fewer subscriptions, and each subscription must be an Amazon SQS, Amazon Data Firehose, or AWS Lambda subscription.
  final pulumi.Input<int?>? maximumMessageSize,

  /// The name of the topic. Topic names must be made up of only uppercase and lowercase ASCII letters, numbers, underscores, and hyphens, and must be between 1 and 256 characters long. For a FIFO (first-in-first-out) topic, the name must end with the `.fifo` suffix. If omitted, the provider will assign a random, unique name. Conflicts with `namePrefix`
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`
  final pulumi.Input<String?>? namePrefix,

  /// The AWS Account ID of the SNS topic owner
  final pulumi.Input<String?>? owner,

  /// The fully-formed AWS policy as JSON.
  final pulumi.Input<String?>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// If `SignatureVersion` should be [1 (SHA1) or 2 (SHA256)](https://docs.aws.amazon.com/sns/latest/dg/sns-verify-signature-of-message.html). The signature version corresponds to the hashing algorithm used while creating the signature of the notifications, subscription confirmations, or unsubscribe confirmation messages sent by Amazon SNS.
  final pulumi.Input<int?>? signatureVersion,

  /// IAM role for failure feedback
  final pulumi.Input<String?>? sqsFailureFeedbackRoleArn,

  /// The IAM role permitted to receive success feedback for this topic
  final pulumi.Input<String?>? sqsSuccessFeedbackRoleArn,

  /// Percentage of success to sample
  final pulumi.Input<int?>? sqsSuccessFeedbackSampleRate,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Tracing mode of an Amazon SNS topic. Valid values: `"PassThrough"`, `"Active"`.
  final pulumi.Input<String?>? tracingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationFailureFeedbackRoleArn': ?applicationFailureFeedbackRoleArn,
      'applicationSuccessFeedbackRoleArn': ?applicationSuccessFeedbackRoleArn,
      'applicationSuccessFeedbackSampleRate':
          ?applicationSuccessFeedbackSampleRate,
      'archivePolicy': ?archivePolicy,
      'arn': ?arn,
      'beginningArchiveTime': ?beginningArchiveTime,
      'contentBasedDeduplication': ?contentBasedDeduplication,
      'deliveryPolicy': ?deliveryPolicy,
      'displayName': ?displayName,
      'fifoThroughputScope': ?fifoThroughputScope,
      'fifoTopic': ?fifoTopic,
      'firehoseFailureFeedbackRoleArn': ?firehoseFailureFeedbackRoleArn,
      'firehoseSuccessFeedbackRoleArn': ?firehoseSuccessFeedbackRoleArn,
      'firehoseSuccessFeedbackSampleRate': ?firehoseSuccessFeedbackSampleRate,
      'httpFailureFeedbackRoleArn': ?httpFailureFeedbackRoleArn,
      'httpSuccessFeedbackRoleArn': ?httpSuccessFeedbackRoleArn,
      'httpSuccessFeedbackSampleRate': ?httpSuccessFeedbackSampleRate,
      'kmsMasterKeyId': ?kmsMasterKeyId,
      'lambdaFailureFeedbackRoleArn': ?lambdaFailureFeedbackRoleArn,
      'lambdaSuccessFeedbackRoleArn': ?lambdaSuccessFeedbackRoleArn,
      'lambdaSuccessFeedbackSampleRate': ?lambdaSuccessFeedbackSampleRate,
      'maximumMessageSize': ?maximumMessageSize,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'owner': ?owner,
      'policy': ?policy,
      'region': ?region,
      'signatureVersion': ?signatureVersion,
      'sqsFailureFeedbackRoleArn': ?sqsFailureFeedbackRoleArn,
      'sqsSuccessFeedbackRoleArn': ?sqsSuccessFeedbackRoleArn,
      'sqsSuccessFeedbackSampleRate': ?sqsSuccessFeedbackSampleRate,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tracingConfig': ?tracingConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationFailureFeedbackRoleArn: pulumi.decodeOptionalInput(
        map['applicationFailureFeedbackRoleArn'],
        pulumi.decodeString,
      ),
      applicationSuccessFeedbackRoleArn: pulumi.decodeOptionalInput(
        map['applicationSuccessFeedbackRoleArn'],
        pulumi.decodeString,
      ),
      applicationSuccessFeedbackSampleRate: pulumi.decodeOptionalInput(
        map['applicationSuccessFeedbackSampleRate'],
        pulumi.decodeInt,
      ),
      archivePolicy: pulumi.decodeOptionalInput(
        map['archivePolicy'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      beginningArchiveTime: pulumi.decodeOptionalInput(
        map['beginningArchiveTime'],
        pulumi.decodeString,
      ),
      contentBasedDeduplication: pulumi.decodeOptionalInput(
        map['contentBasedDeduplication'],
        pulumi.decodeBool,
      ),
      deliveryPolicy: pulumi.decodeOptionalInput(
        map['deliveryPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      fifoThroughputScope: pulumi.decodeOptionalInput(
        map['fifoThroughputScope'],
        pulumi.decodeString,
      ),
      fifoTopic: pulumi.decodeOptionalInput(
        map['fifoTopic'],
        pulumi.decodeBool,
      ),
      firehoseFailureFeedbackRoleArn: pulumi.decodeOptionalInput(
        map['firehoseFailureFeedbackRoleArn'],
        pulumi.decodeString,
      ),
      firehoseSuccessFeedbackRoleArn: pulumi.decodeOptionalInput(
        map['firehoseSuccessFeedbackRoleArn'],
        pulumi.decodeString,
      ),
      firehoseSuccessFeedbackSampleRate: pulumi.decodeOptionalInput(
        map['firehoseSuccessFeedbackSampleRate'],
        pulumi.decodeInt,
      ),
      httpFailureFeedbackRoleArn: pulumi.decodeOptionalInput(
        map['httpFailureFeedbackRoleArn'],
        pulumi.decodeString,
      ),
      httpSuccessFeedbackRoleArn: pulumi.decodeOptionalInput(
        map['httpSuccessFeedbackRoleArn'],
        pulumi.decodeString,
      ),
      httpSuccessFeedbackSampleRate: pulumi.decodeOptionalInput(
        map['httpSuccessFeedbackSampleRate'],
        pulumi.decodeInt,
      ),
      kmsMasterKeyId: pulumi.decodeOptionalInput(
        map['kmsMasterKeyId'],
        pulumi.decodeString,
      ),
      lambdaFailureFeedbackRoleArn: pulumi.decodeOptionalInput(
        map['lambdaFailureFeedbackRoleArn'],
        pulumi.decodeString,
      ),
      lambdaSuccessFeedbackRoleArn: pulumi.decodeOptionalInput(
        map['lambdaSuccessFeedbackRoleArn'],
        pulumi.decodeString,
      ),
      lambdaSuccessFeedbackSampleRate: pulumi.decodeOptionalInput(
        map['lambdaSuccessFeedbackSampleRate'],
        pulumi.decodeInt,
      ),
      maximumMessageSize: pulumi.decodeOptionalInput(
        map['maximumMessageSize'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      signatureVersion: pulumi.decodeOptionalInput(
        map['signatureVersion'],
        pulumi.decodeInt,
      ),
      sqsFailureFeedbackRoleArn: pulumi.decodeOptionalInput(
        map['sqsFailureFeedbackRoleArn'],
        pulumi.decodeString,
      ),
      sqsSuccessFeedbackRoleArn: pulumi.decodeOptionalInput(
        map['sqsSuccessFeedbackRoleArn'],
        pulumi.decodeString,
      ),
      sqsSuccessFeedbackSampleRate: pulumi.decodeOptionalInput(
        map['sqsSuccessFeedbackSampleRate'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tracingConfig: pulumi.decodeOptionalInput(
        map['tracingConfig'],
        pulumi.decodeString,
      ),
    );
  }
}
