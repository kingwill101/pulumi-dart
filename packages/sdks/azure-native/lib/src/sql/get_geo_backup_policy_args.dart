// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_geo_backup_policy_args_doc}
/// Arguments for getGeoBackupPolicy.
/// {@endtemplate}
/// {@macro pulumi_sql_get_geo_backup_policy_args_doc}
class const GetGeoBackupPolicyArgs({
  /// The name of the database.
  required final pulumi.Input<String> databaseName,

  /// The name of the Geo backup policy. This should always be 'Default'.
  required final pulumi.Input<String> geoBackupPolicyName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'geoBackupPolicyName': geoBackupPolicyName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      geoBackupPolicyName: pulumi.decodeInput(
        map['geoBackupPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
