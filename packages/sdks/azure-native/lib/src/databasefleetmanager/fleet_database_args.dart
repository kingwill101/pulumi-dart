// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_database_properties.dart';

/// {@template pulumi_databasefleetmanager_fleet_database_args_doc}
/// The set of arguments for FleetDatabase.
/// {@endtemplate}
/// {@macro pulumi_databasefleetmanager_fleet_database_args_doc}
class const FleetDatabaseArgs({
  /// Name of the database.
  final pulumi.Input<String?>? databaseName,

  /// Name of the database fleet.
  required final pulumi.Input<String> fleetName,

  /// Name of the fleetspace.
  required final pulumi.Input<String> fleetspaceName,

  /// Fleet database properties.
  final pulumi.Input<FleetDatabaseProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': ?databaseName,
      'fleetName': fleetName,
      'fleetspaceName': fleetspaceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            FleetDatabaseProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      fleetspaceName: pulumi.decodeInput(
        map['fleetspaceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        FleetDatabaseProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
