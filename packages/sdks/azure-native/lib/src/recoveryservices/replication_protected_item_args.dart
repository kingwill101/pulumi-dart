// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enable_protection_input_properties.dart';

/// {@template pulumi_recoveryservices_replication_protected_item_args_doc}
/// The set of arguments for ReplicationProtectedItem.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_replication_protected_item_args_doc}
class const ReplicationProtectedItemArgs({
  /// Name of the fabric.
  required final pulumi.Input<String> fabricName,

  /// Enable protection input properties.
  final pulumi.Input<EnableProtectionInputProperties?>? properties,

  /// Protection container name.
  required final pulumi.Input<String> protectionContainerName,

  /// A name for the replication protected item.
  final pulumi.Input<String?>? replicatedProtectedItemName,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricName': fabricName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            EnableProtectionInputProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'protectionContainerName': protectionContainerName,
      'replicatedProtectedItemName': ?replicatedProtectedItemName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        EnableProtectionInputProperties.fromMap,
      ),
      protectionContainerName: pulumi.decodeInput(
        map['protectionContainerName'],
        pulumi.decodeString,
      ),
      replicatedProtectedItemName: pulumi.decodeOptionalInput(
        map['replicatedProtectedItemName'],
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
