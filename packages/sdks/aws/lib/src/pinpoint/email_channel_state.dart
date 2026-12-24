// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EmailChannel resources.
class const EmailChannelState({
  /// Application ID.
  final pulumi.Input<String?>? applicationId,

  /// ARN of the Amazon SES configuration set that you want to apply to messages that you send through the channel.
  final pulumi.Input<String?>? configurationSet,

  /// Whether the channel is enabled or disabled. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Email address used to send emails from. You can use email only (`user@example.com`) or friendly address (`User &lt;user@example.com&gt;`). This field comply with [RFC 5322](https://www.ietf.org/rfc/rfc5322.txt).
  final pulumi.Input<String?>? fromAddress,

  /// ARN of an identity verified with SES.
  final pulumi.Input<String?>? identity,

  /// (**Deprecated**) Messages per second that can be sent.
  final pulumi.Input<int?>? messagesPerSecond,

  /// ARN of an IAM role for AWS End User Messaging to use to send email from your campaigns or journeys through Amazon SES.
  final pulumi.Input<String?>? orchestrationSendingRoleArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of an IAM Role used to submit events to Mobile Analytics' event ingestion service.
  final pulumi.Input<String?>? roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'configurationSet': ?configurationSet,
      'enabled': ?enabled,
      'fromAddress': ?fromAddress,
      'identity': ?identity,
      'messagesPerSecond': ?messagesPerSecond,
      'orchestrationSendingRoleArn': ?orchestrationSendingRoleArn,
      'region': ?region,
      'roleArn': ?roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      configurationSet: pulumi.decodeOptionalInput(
        map['configurationSet'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      fromAddress: pulumi.decodeOptionalInput(
        map['fromAddress'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      messagesPerSecond: pulumi.decodeOptionalInput(
        map['messagesPerSecond'],
        pulumi.decodeInt,
      ),
      orchestrationSendingRoleArn: pulumi.decodeOptionalInput(
        map['orchestrationSendingRoleArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
