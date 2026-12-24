// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mssql_get_managed_database_get_managed_database_args_doc}
/// Arguments for getManagedDatabase.
/// {@endtemplate}
/// {@macro pulumi_mssql_get_managed_database_get_managed_database_args_doc}
class const GetManagedDatabaseArgs({
  /// The SQL Managed Instance ID.
  required final pulumi.Input<String> managedInstanceId,

  /// The name of this Azure SQL Azure Managed Database.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedInstanceId': managedInstanceId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedInstanceId: pulumi.decodeInput(
        map['managedInstanceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
