// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_throttle_setting.dart';

/// Input properties used for looking up and filtering Account resources.
class const AccountState({
  /// Version of the API keys used for the account.
  final pulumi.Input<String?>? apiKeyVersion,

  /// ARN of an IAM role for CloudWatch (to allow logging & monitoring). See more [in AWS Docs](https://docs.aws.amazon.com/apigateway/latest/developerguide/how-to-stage-settings.html#how-to-stage-settings-console). Logging & monitoring can be enabled/disabled and otherwise tuned on the API Gateway Stage level.
  final pulumi.Input<String?>? cloudwatchRoleArn,

  /// List of features supported for the account.
  final pulumi.Input<List<String>?>? features,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Account-Level throttle settings. See `throttleSettings` Block below.
  final pulumi.Input<List<AccountThrottleSetting>?>? throttleSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeyVersion': ?apiKeyVersion,
      'cloudwatchRoleArn': ?cloudwatchRoleArn,
      'features': ?features,
      'region': ?region,
      'throttleSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountThrottleSetting>,
            List<Map<String, dynamic>>
          >(
            throttleSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AccountThrottleSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeyVersion: pulumi.decodeOptionalInput(
        map['apiKeyVersion'],
        pulumi.decodeString,
      ),
      cloudwatchRoleArn: pulumi.decodeOptionalInput(
        map['cloudwatchRoleArn'],
        pulumi.decodeString,
      ),
      features: pulumi.decodeOptionalInput(
        map['features'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      throttleSettings: pulumi.decodeOptionalInput(
        map['throttleSettings'],
        (value) =>
            pulumi.decodeObjectList(value, AccountThrottleSetting.fromMap),
      ),
    );
  }
}
