// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'geo_backup_policy_state.dart';

/// {@template pulumi_sql_geo_backup_policy_args_doc}
/// The set of arguments for GeoBackupPolicy.
/// {@endtemplate}
/// {@macro pulumi_sql_geo_backup_policy_args_doc}
class const GeoBackupPolicyArgs({
  /// The name of the database.
  required final pulumi.Input<String> databaseName,

  /// The name of the Geo backup policy. This should always be 'Default'.
  final pulumi.Input<String?>? geoBackupPolicyName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The state of the geo backup policy.
  required final pulumi.Input<GeoBackupPolicyState> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'geoBackupPolicyName': ?geoBackupPolicyName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'state': pulumi.Input.mapInputValue<GeoBackupPolicyState, String>(
        state,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      geoBackupPolicyName: pulumi.decodeOptionalInput(
        map['geoBackupPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      state: pulumi.decodeEnumInput(
        map['state'],
        GeoBackupPolicyState.fromValue,
      ),
    );
  }
}
