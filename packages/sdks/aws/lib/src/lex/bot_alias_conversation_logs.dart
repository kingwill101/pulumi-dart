// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bot_alias_conversation_logs_log_setting.dart';

class const BotAliasConversationLogs({
  /// ARN of the IAM role used to write your logs to CloudWatch Logs or an S3 bucket. Must be between 20 and 2048 characters in length.
  required final pulumi.Input<String> iamRoleArn,

  /// The settings for your conversation logs. You can log text, audio, or both. Attributes are documented under log_settings.
  final pulumi.Input<List<BotAliasConversationLogsLogSetting>?>? logSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iamRoleArn': iamRoleArn,
      'logSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<BotAliasConversationLogsLogSetting>,
            List<Map<String, dynamic>>
          >(
            logSettings,
            (value) =>
                pulumi.Input.encodeList<
                  BotAliasConversationLogsLogSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iamRoleArn: pulumi.decodeInput(map['iamRoleArn'], pulumi.decodeString),
      logSettings: pulumi.decodeOptionalInput(
        map['logSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          BotAliasConversationLogsLogSetting.fromMap,
        ),
      ),
    );
  }
}
