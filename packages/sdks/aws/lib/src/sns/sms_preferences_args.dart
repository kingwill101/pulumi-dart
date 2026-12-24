// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sns_sms_preferences_sms_preferences_args_doc}
/// The set of arguments for SmsPreferences.
/// {@endtemplate}
/// {@macro pulumi_sns_sms_preferences_sms_preferences_args_doc}
class const SmsPreferencesArgs({
  /// A string, such as your business brand, that is displayed as the sender on the receiving device.
  final pulumi.Input<String?>? defaultSenderId,

  /// The type of SMS message that you will send by default. Possible values are: Promotional, Transactional
  final pulumi.Input<String?>? defaultSmsType,

  /// The ARN of the IAM role that allows Amazon SNS to write logs about SMS deliveries in CloudWatch Logs.
  final pulumi.Input<String?>? deliveryStatusIamRoleArn,

  /// The percentage of successful SMS deliveries for which Amazon SNS will write logs in CloudWatch Logs. The value must be between 0 and 100.
  final pulumi.Input<String?>? deliveryStatusSuccessSamplingRate,

  /// The maximum amount in USD that you are willing to spend each month to send SMS messages.
  final pulumi.Input<int?>? monthlySpendLimit,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the Amazon S3 bucket to receive daily SMS usage reports from Amazon SNS.
  final pulumi.Input<String?>? usageReportS3Bucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultSenderId': ?defaultSenderId,
      'defaultSmsType': ?defaultSmsType,
      'deliveryStatusIamRoleArn': ?deliveryStatusIamRoleArn,
      'deliveryStatusSuccessSamplingRate': ?deliveryStatusSuccessSamplingRate,
      'monthlySpendLimit': ?monthlySpendLimit,
      'region': ?region,
      'usageReportS3Bucket': ?usageReportS3Bucket,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultSenderId: pulumi.decodeOptionalInput(
        map['defaultSenderId'],
        pulumi.decodeString,
      ),
      defaultSmsType: pulumi.decodeOptionalInput(
        map['defaultSmsType'],
        pulumi.decodeString,
      ),
      deliveryStatusIamRoleArn: pulumi.decodeOptionalInput(
        map['deliveryStatusIamRoleArn'],
        pulumi.decodeString,
      ),
      deliveryStatusSuccessSamplingRate: pulumi.decodeOptionalInput(
        map['deliveryStatusSuccessSamplingRate'],
        pulumi.decodeString,
      ),
      monthlySpendLimit: pulumi.decodeOptionalInput(
        map['monthlySpendLimit'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      usageReportS3Bucket: pulumi.decodeOptionalInput(
        map['usageReportS3Bucket'],
        pulumi.decodeString,
      ),
    );
  }
}
