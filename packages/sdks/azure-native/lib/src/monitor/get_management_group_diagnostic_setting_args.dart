// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_get_management_group_diagnostic_setting_args_doc}
/// Arguments for getManagementGroupDiagnosticSetting.
/// {@endtemplate}
/// {@macro pulumi_monitor_get_management_group_diagnostic_setting_args_doc}
class const GetManagementGroupDiagnosticSettingArgs({
  /// The management group id.
  required final pulumi.Input<String> managementGroupId,

  /// The name of the diagnostic setting.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroupId': managementGroupId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
