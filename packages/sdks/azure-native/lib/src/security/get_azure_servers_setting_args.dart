// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_azure_servers_setting_args_doc}
/// Arguments for getAzureServersSetting.
/// {@endtemplate}
/// {@macro pulumi_security_get_azure_servers_setting_args_doc}
class const GetAzureServersSettingArgs({
  /// The kind of the server vulnerability assessments setting
  required final pulumi.Input<String> settingKind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'settingKind': settingKind};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      settingKind: pulumi.decodeInput(map['settingKind'], pulumi.decodeString),
    );
  }
}
