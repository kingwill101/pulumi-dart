// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databasefleetmanager_get_fleet_database_args_doc}
/// Arguments for getFleetDatabase.
/// {@endtemplate}
/// {@macro pulumi_databasefleetmanager_get_fleet_database_args_doc}
class const GetFleetDatabaseArgs({
  /// Name of the database.
  required final pulumi.Input<String> databaseName,

  /// Name of the database fleet.
  required final pulumi.Input<String> fleetName,

  /// Name of the fleetspace.
  required final pulumi.Input<String> fleetspaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'fleetName': fleetName,
      'fleetspaceName': fleetspaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      fleetspaceName: pulumi.decodeInput(
        map['fleetspaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
