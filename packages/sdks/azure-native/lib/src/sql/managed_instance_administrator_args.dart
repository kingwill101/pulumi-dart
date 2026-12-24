// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_managed_instance_administrator_args_doc}
/// The set of arguments for ManagedInstanceAdministrator.
/// {@endtemplate}
/// {@macro pulumi_sql_managed_instance_administrator_args_doc}
class const ManagedInstanceAdministratorArgs({
  final pulumi.Input<String?>? administratorName,

  /// Type of the managed instance administrator.
  required final pulumi.Input<dynamic> administratorType,

  /// Login name of the managed instance administrator.
  required final pulumi.Input<String> login,

  /// The name of the managed instance.
  required final pulumi.Input<String> managedInstanceName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// SID (object ID) of the managed instance administrator.
  required final pulumi.Input<String> sid,

  /// Tenant ID of the managed instance administrator.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorName': ?administratorName,
      'administratorType': administratorType,
      'login': login,
      'managedInstanceName': managedInstanceName,
      'resourceGroupName': resourceGroupName,
      'sid': sid,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorName: pulumi.decodeOptionalInput(
        map['administratorName'],
        pulumi.decodeString,
      ),
      administratorType: pulumi.decodeInput(
        map['administratorType'],
        (value) => value,
      ),
      login: pulumi.decodeInput(map['login'], pulumi.decodeString),
      managedInstanceName: pulumi.decodeInput(
        map['managedInstanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sid: pulumi.decodeInput(map['sid'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
