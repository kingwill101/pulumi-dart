// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_static_site_build_database_connection_args_doc}
/// The set of arguments for StaticSiteBuildDatabaseConnection.
/// {@endtemplate}
/// {@macro pulumi_web_static_site_build_database_connection_args_doc}
class const StaticSiteBuildDatabaseConnectionArgs({
  /// If present, the identity is used in conjunction with connection string to connect to the database. Use of the system-assigned managed identity is indicated with the string 'SystemAssigned', while use of a user-assigned managed identity is indicated with the resource id of the managed identity resource.
  final pulumi.Input<String?>? connectionIdentity,

  /// The connection string to use to connect to the database.
  final pulumi.Input<String?>? connectionString,

  /// Name of the database connection.
  final pulumi.Input<String?>? databaseConnectionName,

  /// The stage site identifier.
  required final pulumi.Input<String> environmentName,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the static site
  required final pulumi.Input<String> name,

  /// The region of the database resource.
  required final pulumi.Input<String> region,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource id of the database.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionIdentity': ?connectionIdentity,
      'connectionString': ?connectionString,
      'databaseConnectionName': ?databaseConnectionName,
      'environmentName': environmentName,
      'kind': ?kind,
      'name': name,
      'region': region,
      'resourceGroupName': resourceGroupName,
      'resourceId': resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionIdentity: pulumi.decodeOptionalInput(
        map['connectionIdentity'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      databaseConnectionName: pulumi.decodeOptionalInput(
        map['databaseConnectionName'],
        pulumi.decodeString,
      ),
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
