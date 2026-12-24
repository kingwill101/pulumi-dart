// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azuredata_get_sql_server_registration_args_doc}
/// Arguments for getSqlServerRegistration.
/// {@endtemplate}
/// {@macro pulumi_azuredata_get_sql_server_registration_args_doc}
class const GetSqlServerRegistrationArgs({
  /// Name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the SQL Server registration.
  required final pulumi.Input<String> sqlServerRegistrationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'sqlServerRegistrationName': sqlServerRegistrationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlServerRegistrationName: pulumi.decodeInput(
        map['sqlServerRegistrationName'],
        pulumi.decodeString,
      ),
    );
  }
}
