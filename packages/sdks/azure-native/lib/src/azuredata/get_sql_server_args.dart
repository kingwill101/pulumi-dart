// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azuredata_get_sql_server_args_doc}
/// Arguments for getSqlServer.
/// {@endtemplate}
/// {@macro pulumi_azuredata_get_sql_server_args_doc}
class const GetSqlServerArgs({
  /// The child resources to include in the response.
  final pulumi.Input<String?>? expand,

  /// Name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the SQL Server.
  required final pulumi.Input<String> sqlServerName,

  /// Name of the SQL Server registration.
  required final pulumi.Input<String> sqlServerRegistrationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'resourceGroupName': resourceGroupName,
      'sqlServerName': sqlServerName,
      'sqlServerRegistrationName': sqlServerRegistrationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlServerName: pulumi.decodeInput(
        map['sqlServerName'],
        pulumi.decodeString,
      ),
      sqlServerRegistrationName: pulumi.decodeInput(
        map['sqlServerRegistrationName'],
        pulumi.decodeString,
      ),
    );
  }
}
