// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MoverAgent resources.
class const MoverAgentState({
  /// Specifies the fully qualified ID of the Hybrid Compute resource for the Storage Mover Agent. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? arcVirtualMachineId,

  /// Specifies the Hybrid Compute resource's unique SMBIOS ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? arcVirtualMachineUuid,

  /// Specifies a description for this Storage Mover Agent.
  final pulumi.Input<String?>? description,

  /// Specifies the name which should be used for this Storage Mover Agent. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the Storage Mover that this Agent should be connected to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageMoverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcVirtualMachineId': ?arcVirtualMachineId,
      'arcVirtualMachineUuid': ?arcVirtualMachineUuid,
      'description': ?description,
      'name': ?name,
      'storageMoverId': ?storageMoverId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcVirtualMachineId: pulumi.decodeOptionalInput(
        map['arcVirtualMachineId'],
        pulumi.decodeString,
      ),
      arcVirtualMachineUuid: pulumi.decodeOptionalInput(
        map['arcVirtualMachineUuid'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageMoverId: pulumi.decodeOptionalInput(
        map['storageMoverId'],
        pulumi.decodeString,
      ),
    );
  }
}
