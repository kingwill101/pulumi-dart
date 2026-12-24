// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enable_migration_input_properties.dart';

/// {@template pulumi_recoveryservices_replication_migration_item_args_doc}
/// The set of arguments for ReplicationMigrationItem.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_replication_migration_item_args_doc}
class const ReplicationMigrationItemArgs({
  /// Fabric name.
  required final pulumi.Input<String> fabricName,

  /// Migration item name.
  final pulumi.Input<String?>? migrationItemName,

  /// Enable migration input properties.
  required final pulumi.Input<EnableMigrationInputProperties> properties,

  /// Protection container name.
  required final pulumi.Input<String> protectionContainerName,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricName': fabricName,
      'migrationItemName': ?migrationItemName,
      'properties':
          pulumi.Input.mapInputValue<
            EnableMigrationInputProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'protectionContainerName': protectionContainerName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      migrationItemName: pulumi.decodeOptionalInput(
        map['migrationItemName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        EnableMigrationInputProperties.fromMap,
      ),
      protectionContainerName: pulumi.decodeInput(
        map['protectionContainerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
