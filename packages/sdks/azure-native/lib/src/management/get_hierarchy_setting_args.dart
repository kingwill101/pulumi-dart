// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_management_get_hierarchy_setting_args_doc}
/// Arguments for getHierarchySetting.
/// {@endtemplate}
/// {@macro pulumi_management_get_hierarchy_setting_args_doc}
class const GetHierarchySettingArgs({
  /// Management Group ID.
  required final pulumi.Input<String> groupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupId': groupId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
    );
  }
}
