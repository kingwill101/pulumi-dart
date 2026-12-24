// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mssql_managed_instance_active_directory_administrator_managed_instance_active_directory_administrator_args_doc}
/// The set of arguments for ManagedInstanceActiveDirectoryAdministrator.
/// {@endtemplate}
/// {@macro pulumi_mssql_managed_instance_active_directory_administrator_managed_instance_active_directory_administrator_args_doc}
class const ManagedInstanceActiveDirectoryAdministratorArgs({
  /// When `true`, only permit logins from AAD users and administrators. When `false`, also allow local database users.
  final pulumi.Input<bool?>? azureadAuthenticationOnly,

  /// The login name of the principal to set as the Managed Instance Administrator.
  required final pulumi.Input<String> loginUsername,

  /// The ID of the Azure SQL Managed Instance for which to set the administrator. Changing this forces a new resource to be created.
  required final pulumi.Input<String> managedInstanceId,

  /// The Object ID of the principal to set as the Managed Instance Administrator.
  required final pulumi.Input<String> objectId,

  /// The Azure Active Directory Tenant ID.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureadAuthenticationOnly': ?azureadAuthenticationOnly,
      'loginUsername': loginUsername,
      'managedInstanceId': managedInstanceId,
      'objectId': objectId,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureadAuthenticationOnly: pulumi.decodeOptionalInput(
        map['azureadAuthenticationOnly'],
        pulumi.decodeBool,
      ),
      loginUsername: pulumi.decodeInput(
        map['loginUsername'],
        pulumi.decodeString,
      ),
      managedInstanceId: pulumi.decodeInput(
        map['managedInstanceId'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
