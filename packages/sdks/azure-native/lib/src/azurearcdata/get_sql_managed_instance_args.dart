// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurearcdata_get_sql_managed_instance_args_doc}
/// Arguments for getSqlManagedInstance.
/// {@endtemplate}
/// {@macro pulumi_azurearcdata_get_sql_managed_instance_args_doc}
class const GetSqlManagedInstanceArgs({
  /// The name of the Azure resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Name of SQL Managed Instance
  required final pulumi.Input<String> sqlManagedInstanceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'sqlManagedInstanceName': sqlManagedInstanceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlManagedInstanceName: pulumi.decodeInput(
        map['sqlManagedInstanceName'],
        pulumi.decodeString,
      ),
    );
  }
}
