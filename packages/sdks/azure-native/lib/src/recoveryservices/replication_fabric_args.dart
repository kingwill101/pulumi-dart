// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fabric_creation_input_properties.dart';

/// {@template pulumi_recoveryservices_replication_fabric_args_doc}
/// The set of arguments for ReplicationFabric.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_replication_fabric_args_doc}
class const ReplicationFabricArgs({
  /// Name of the ASR fabric.
  final pulumi.Input<String?>? fabricName,

  /// Fabric creation input.
  final pulumi.Input<FabricCreationInputProperties?>? properties,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricName': ?fabricName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            FabricCreationInputProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricName: pulumi.decodeOptionalInput(
        map['fabricName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        FabricCreationInputProperties.fromMap,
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
