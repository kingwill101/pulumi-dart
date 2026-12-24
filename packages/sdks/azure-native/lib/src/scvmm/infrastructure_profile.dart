// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'checkpoint.dart';

/// Specifies the vmmServer infrastructure specific settings for the virtual machine instance.
class const InfrastructureProfile({
  /// Gets or sets the bios guid for the vm.
  final pulumi.Input<String?>? biosGuid,

  /// Type of checkpoint supported for the vm.
  final pulumi.Input<String?>? checkpointType,

  /// Checkpoints in the vm.
  final pulumi.Input<List<Checkpoint>?>? checkpoints,

  /// ARM Id of the cloud resource to use for deploying the vm.
  final pulumi.Input<String?>? cloudId,

  /// Gets or sets the generation for the vm.
  final pulumi.Input<int?>? generation,

  /// Gets or sets the inventory Item ID for the resource.
  final pulumi.Input<String?>? inventoryItemId,

  /// ARM Id of the template resource to use for deploying the vm.
  final pulumi.Input<String?>? templateId,

  /// Unique ID of the virtual machine.
  final pulumi.Input<String?>? uuid,

  /// VMName is the name of VM on the SCVMM server.
  final pulumi.Input<String?>? vmName,

  /// ARM Id of the vmmServer resource in which this resource resides.
  final pulumi.Input<String?>? vmmServerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'biosGuid': ?biosGuid,
      'checkpointType': ?checkpointType,
      'checkpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<Checkpoint>,
            List<Map<String, dynamic>>
          >(
            checkpoints,
            (value) =>
                pulumi.Input.encodeList<Checkpoint, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'cloudId': ?cloudId,
      'generation': ?generation,
      'inventoryItemId': ?inventoryItemId,
      'templateId': ?templateId,
      'uuid': ?uuid,
      'vmName': ?vmName,
      'vmmServerId': ?vmmServerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      biosGuid: pulumi.decodeOptionalInput(
        map['biosGuid'],
        pulumi.decodeString,
      ),
      checkpointType: pulumi.decodeOptionalInput(
        map['checkpointType'],
        pulumi.decodeString,
      ),
      checkpoints: pulumi.decodeOptionalInput(
        map['checkpoints'],
        (value) => pulumi.decodeObjectList(value, Checkpoint.fromMap),
      ),
      cloudId: pulumi.decodeOptionalInput(map['cloudId'], pulumi.decodeString),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeInt,
      ),
      inventoryItemId: pulumi.decodeOptionalInput(
        map['inventoryItemId'],
        pulumi.decodeString,
      ),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
      vmName: pulumi.decodeOptionalInput(map['vmName'], pulumi.decodeString),
      vmmServerId: pulumi.decodeOptionalInput(
        map['vmmServerId'],
        pulumi.decodeString,
      ),
    );
  }
}
