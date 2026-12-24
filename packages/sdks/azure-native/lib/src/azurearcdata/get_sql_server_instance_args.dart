// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurearcdata_get_sql_server_instance_args_doc}
/// Arguments for getSqlServerInstance.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_get_sql_server_instance_args_doc}
class const GetSqlServerInstanceArgs({
  /// The name of the Azure resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Name of SQL Server Instance
  required final pulumi.Input<String> sqlServerInstanceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'sqlServerInstanceName': sqlServerInstanceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlServerInstanceName: pulumi.decodeInput(
        map['sqlServerInstanceName'],
        pulumi.decodeString,
      ),
    );
  }
}
