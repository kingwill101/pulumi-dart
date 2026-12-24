// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TopicSubscription resources.
class const TopicSubscriptionState({
  /// ARN of the subscription.
  final pulumi.Input<String?>? arn,

  /// Integer indicating number of minutes to wait in retrying mode for fetching subscription ARN before marking it as failure. Only applicable for HTTP and HTTPS protocols. Default is `1`.
  final pulumi.Input<int?>? confirmationTimeoutInMinutes,

  /// Whether the subscription confirmation request was authenticated.
  final pulumi.Input<bool?>? confirmationWasAuthenticated,

  /// JSON String with the delivery policy (retries, backoff, etc.) that will be used in the subscription - this only applies to HTTP/S subscriptions. Refer to the [SNS docs](https://docs.aws.amazon.com/sns/latest/dg/DeliveryPolicies.html) for more details.
  final pulumi.Input<String?>? deliveryPolicy,

  /// Endpoint to send data to. The contents vary with the protocol. See details below.
  final pulumi.Input<String?>? endpoint,

  /// Whether the endpoint is capable of [auto confirming subscription](http://docs.aws.amazon.com/sns/latest/dg/SendMessageToHttp.html#SendMessageToHttp.prepare) (e.g., PagerDuty). Default is `false`.
  final pulumi.Input<bool?>? endpointAutoConfirms,

  /// JSON String with the filter policy that will be used in the subscription to filter messages seen by the target resource. Refer to the [SNS docs](https://docs.aws.amazon.com/sns/latest/dg/message-filtering.html) for more details.
  final pulumi.Input<String?>? filterPolicy,

  /// Whether the `filterPolicy` applies to `MessageAttributes` (default) or `MessageBody`.
  final pulumi.Input<String?>? filterPolicyScope,

  /// AWS account ID of the subscription's owner.
  final pulumi.Input<String?>? ownerId,

  /// Whether the subscription has not been confirmed.
  final pulumi.Input<bool?>? pendingConfirmation,

  /// Protocol to use. Valid values are: `sqs`, `sms`, `lambda`, `firehose`, and `application`. Protocols `email`, `email-json`, `http` and `https` are also valid but partially supported. See details below.
  final pulumi.Input<String?>? protocol,

  /// Whether to enable raw message delivery (the original message is directly passed, not wrapped in JSON with the original message in the message property). Default is `false`.
  final pulumi.Input<bool?>? rawMessageDelivery,

  /// JSON String with the redrive policy that will be used in the subscription. Refer to the [SNS docs](https://docs.aws.amazon.com/sns/latest/dg/sns-dead-letter-queues.html#how-messages-moved-into-dead-letter-queue) for more details.
  final pulumi.Input<String?>? redrivePolicy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// JSON String with the archived message replay policy that will be used in the subscription. Refer to the [SNS docs](https://docs.aws.amazon.com/sns/latest/dg/message-archiving-and-replay-subscriber.html) for more details.
  final pulumi.Input<String?>? replayPolicy,

  /// ARN of the IAM role to publish to Kinesis Data Firehose delivery stream. Refer to [SNS docs](https://docs.aws.amazon.com/sns/latest/dg/sns-firehose-as-subscriber.html).
  final pulumi.Input<String?>? subscriptionRoleArn,

  /// ARN of the SNS topic to subscribe to.
  ///
  /// The following arguments are optional:
  final pulumi.Input<dynamic>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'confirmationTimeoutInMinutes': ?confirmationTimeoutInMinutes,
      'confirmationWasAuthenticated': ?confirmationWasAuthenticated,
      'deliveryPolicy': ?deliveryPolicy,
      'endpoint': ?endpoint,
      'endpointAutoConfirms': ?endpointAutoConfirms,
      'filterPolicy': ?filterPolicy,
      'filterPolicyScope': ?filterPolicyScope,
      'ownerId': ?ownerId,
      'pendingConfirmation': ?pendingConfirmation,
      'protocol': ?protocol,
      'rawMessageDelivery': ?rawMessageDelivery,
      'redrivePolicy': ?redrivePolicy,
      'region': ?region,
      'replayPolicy': ?replayPolicy,
      'subscriptionRoleArn': ?subscriptionRoleArn,
      'topic': ?topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      confirmationTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['confirmationTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      confirmationWasAuthenticated: pulumi.decodeOptionalInput(
        map['confirmationWasAuthenticated'],
        pulumi.decodeBool,
      ),
      deliveryPolicy: pulumi.decodeOptionalInput(
        map['deliveryPolicy'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      endpointAutoConfirms: pulumi.decodeOptionalInput(
        map['endpointAutoConfirms'],
        pulumi.decodeBool,
      ),
      filterPolicy: pulumi.decodeOptionalInput(
        map['filterPolicy'],
        pulumi.decodeString,
      ),
      filterPolicyScope: pulumi.decodeOptionalInput(
        map['filterPolicyScope'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      pendingConfirmation: pulumi.decodeOptionalInput(
        map['pendingConfirmation'],
        pulumi.decodeBool,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      rawMessageDelivery: pulumi.decodeOptionalInput(
        map['rawMessageDelivery'],
        pulumi.decodeBool,
      ),
      redrivePolicy: pulumi.decodeOptionalInput(
        map['redrivePolicy'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replayPolicy: pulumi.decodeOptionalInput(
        map['replayPolicy'],
        pulumi.decodeString,
      ),
      subscriptionRoleArn: pulumi.decodeOptionalInput(
        map['subscriptionRoleArn'],
        pulumi.decodeString,
      ),
      topic: pulumi.decodeOptionalInput(map['topic'], (value) => value),
    );
  }
}
