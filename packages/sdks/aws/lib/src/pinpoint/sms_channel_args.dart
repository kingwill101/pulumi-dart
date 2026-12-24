// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_pinpoint_sms_channel_sms_channel_args_doc}
/// The set of arguments for SmsChannel.
/// {@endtemplate}
/// {@macro pulumi_pinpoint_sms_channel_sms_channel_args_doc}
class const SmsChannelArgs({
  /// ID of the application.
  required final pulumi.Input<String> applicationId,

  /// Whether the channel is enabled or disabled. By default, it is set to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of the sender for your messages.
  final pulumi.Input<String?>? senderId,

  /// Short Code registered with the phone provider.
  final pulumi.Input<String?>? shortCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'enabled': ?enabled,
      'region': ?region,
      'senderId': ?senderId,
      'shortCode': ?shortCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      senderId: pulumi.decodeOptionalInput(
        map['senderId'],
        pulumi.decodeString,
      ),
      shortCode: pulumi.decodeOptionalInput(
        map['shortCode'],
        pulumi.decodeString,
      ),
    );
  }
}
