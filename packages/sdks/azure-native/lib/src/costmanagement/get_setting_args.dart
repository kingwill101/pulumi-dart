// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_costmanagement_get_setting_args_doc}
/// Arguments for getSetting.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_get_setting_args_doc}
class const GetSettingArgs({
  /// Name of the setting. Allowed values: myscope
  required final pulumi.Input<String> settingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'settingName': settingName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      settingName: pulumi.decodeInput(map['settingName'], pulumi.decodeString),
    );
  }
}
