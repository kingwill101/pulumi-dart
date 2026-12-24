// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_get_static_site_database_connection_args_doc}
/// Arguments for getStaticSiteDatabaseConnection.
/// {@endtemplate}
/// {@macro pulumi_web_get_static_site_database_connection_args_doc}
class const GetStaticSiteDatabaseConnectionArgs({
  /// Name of the database connection.
  required final pulumi.Input<String> databaseConnectionName,

  /// Name of the static site
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseConnectionName': databaseConnectionName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseConnectionName: pulumi.decodeInput(
        map['databaseConnectionName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
