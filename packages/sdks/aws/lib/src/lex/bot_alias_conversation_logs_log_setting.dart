// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BotAliasConversationLogsLogSetting({
  /// The destination where logs are delivered. Options are `CLOUDWATCH_LOGS` or `S3`.
  required final pulumi.Input<String> destination,

  /// ARN of the key used to encrypt audio logs in an S3 bucket. This can only be specified when `destination` is set to `S3`. Must be between 20 and 2048 characters in length.
  final pulumi.Input<String?>? kmsKeyArn,

  /// The type of logging that is enabled. Options are `AUDIO` or `TEXT`.
  required final pulumi.Input<String> logType,

  /// ARN of the CloudWatch Logs log group or S3 bucket where the logs are delivered. Must be less than or equal to 2048 characters in length.
  required final pulumi.Input<String> resourceArn,

  /// The prefix of the S3 object key for `AUDIO` logs or the log stream name for `TEXT` logs.
  final pulumi.Input<String?>? resourcePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': destination,
      'kmsKeyArn': ?kmsKeyArn,
      'logType': logType,
      'resourceArn': resourceArn,
      'resourcePrefix': ?resourcePrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      logType: pulumi.decodeInput(map['logType'], pulumi.decodeString),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
      resourcePrefix: pulumi.decodeOptionalInput(
        map['resourcePrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
