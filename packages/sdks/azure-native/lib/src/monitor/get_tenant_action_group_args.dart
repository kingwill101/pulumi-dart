// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_get_tenant_action_group_args_doc}
/// Arguments for getTenantActionGroup.
/// {@endtemplate}
/// {@macro pulumi_monitor_get_tenant_action_group_args_doc}
class const GetTenantActionGroupArgs({
  /// The management group ID.
  required final pulumi.Input<String> managementGroupId,

  /// The name of the action group.
  required final pulumi.Input<String> tenantActionGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroupId': managementGroupId,
      'tenantActionGroupName': tenantActionGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      tenantActionGroupName: pulumi.decodeInput(
        map['tenantActionGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
