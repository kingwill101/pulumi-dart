// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'checkpoint_response.dart';

/// Specifies the vmmServer infrastructure specific settings for the virtual machine instance.
class const InfrastructureProfileResponse({
  /// Gets or sets the bios guid for the vm.
  final pulumi.Input<String?>? biosGuid,

  /// Type of checkpoint supported for the vm.
  final pulumi.Input<String?>? checkpointType,

  /// Checkpoints in the vm.
  final pulumi.Input<List<CheckpointResponse>?>? checkpoints,

  /// ARM Id of the cloud resource to use for deploying the vm.
  final pulumi.Input<String?>? cloudId,

  /// Gets or sets the generation for the vm.
  final pulumi.Input<int?>? generation,

  /// Gets or sets the inventory Item ID for the resource.
  final pulumi.Input<String?>? inventoryItemId,

  /// Last restored checkpoint in the vm.
  required final pulumi.Input<CheckpointResponse> lastRestoredVMCheckpoint,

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
            List<CheckpointResponse>,
            List<Map<String, dynamic>>
          >(
            checkpoints,
            (value) =>
                pulumi.Input.encodeList<
                  CheckpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cloudId': ?cloudId,
      'generation': ?generation,
      'inventoryItemId': ?inventoryItemId,
      'lastRestoredVMCheckpoint':
          pulumi.Input.mapInputValue<CheckpointResponse, Map<String, dynamic>>(
            lastRestoredVMCheckpoint,
            (value) => value.toMap(),
          ),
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
        (value) => pulumi.decodeObjectList(value, CheckpointResponse.fromMap),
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
      lastRestoredVMCheckpoint: pulumi.decodeObjectInput(
        map['lastRestoredVMCheckpoint'],
        CheckpointResponse.fromMap,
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
