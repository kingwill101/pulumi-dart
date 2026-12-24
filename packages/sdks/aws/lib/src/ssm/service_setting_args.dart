// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ssm_service_setting_service_setting_args_doc}
/// The set of arguments for ServiceSetting.
/// {@endtemplate}
/// {@macro pulumi_ssm_service_setting_service_setting_args_doc}
class const ServiceSettingArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the service setting. Valid values are shown in the [AWS documentation](https://docs.aws.amazon.com/systems-manager/latest/APIReference/API_GetServiceSetting.html#API_GetServiceSetting_RequestSyntax).
  required final pulumi.Input<String> settingId,

  /// Value of the service setting.
  required final pulumi.Input<String> settingValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'settingId': settingId,
      'settingValue': settingValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      settingId: pulumi.decodeInput(map['settingId'], pulumi.decodeString),
      settingValue: pulumi.decodeInput(
        map['settingValue'],
        pulumi.decodeString,
      ),
    );
  }
}
