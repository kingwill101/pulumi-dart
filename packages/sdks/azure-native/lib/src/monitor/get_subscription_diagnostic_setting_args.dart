// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_get_subscription_diagnostic_setting_args_doc}
/// Arguments for getSubscriptionDiagnosticSetting.
/// {@endtemplate}
/// {@macro pulumi_monitor_get_subscription_diagnostic_setting_args_doc}
class const GetSubscriptionDiagnosticSettingArgs({
  /// The name of the diagnostic setting.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
