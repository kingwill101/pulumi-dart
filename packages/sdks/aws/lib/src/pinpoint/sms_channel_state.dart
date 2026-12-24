// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SmsChannel resources.
class const SmsChannelState({
  /// ID of the application.
  final pulumi.Input<String?>? applicationId,

  /// Whether the channel is enabled or disabled. By default, it is set to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Maximum number of promotional messages that can be sent per second.
  final pulumi.Input<int?>? promotionalMessagesPerSecond,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of the sender for your messages.
  final pulumi.Input<String?>? senderId,

  /// Short Code registered with the phone provider.
  final pulumi.Input<String?>? shortCode,

  /// Maximum number of transactional messages per second that can be sent.
  final pulumi.Input<int?>? transactionalMessagesPerSecond,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'enabled': ?enabled,
      'promotionalMessagesPerSecond': ?promotionalMessagesPerSecond,
      'region': ?region,
      'senderId': ?senderId,
      'shortCode': ?shortCode,
      'transactionalMessagesPerSecond': ?transactionalMessagesPerSecond,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      promotionalMessagesPerSecond: pulumi.decodeOptionalInput(
        map['promotionalMessagesPerSecond'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      senderId: pulumi.decodeOptionalInput(
        map['senderId'],
        pulumi.decodeString,
      ),
      shortCode: pulumi.decodeOptionalInput(
        map['shortCode'],
        pulumi.decodeString,
      ),
      transactionalMessagesPerSecond: pulumi.decodeOptionalInput(
        map['transactionalMessagesPerSecond'],
        pulumi.decodeInt,
      ),
    );
  }
}
