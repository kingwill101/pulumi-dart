// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering HypervNetworkMapping resources.
class const HypervNetworkMappingState({
  /// The name of the HyperV network mapping. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Recovery Services Vault where the HyperV network mapping should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? recoveryVaultId,

  /// The Name of the primary network. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sourceNetworkName,

  /// Specifies the name of source System Center Virtual Machine Manager where the source network exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sourceSystemCenterVirtualMachineManagerName,

  /// The id of the recovery network. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? targetNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'recoveryVaultId': ?recoveryVaultId,
      'sourceNetworkName': ?sourceNetworkName,
      'sourceSystemCenterVirtualMachineManagerName':
          ?sourceSystemCenterVirtualMachineManagerName,
      'targetNetworkId': ?targetNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recoveryVaultId: pulumi.decodeOptionalInput(
        map['recoveryVaultId'],
        pulumi.decodeString,
      ),
      sourceNetworkName: pulumi.decodeOptionalInput(
        map['sourceNetworkName'],
        pulumi.decodeString,
      ),
      sourceSystemCenterVirtualMachineManagerName: pulumi.decodeOptionalInput(
        map['sourceSystemCenterVirtualMachineManagerName'],
        pulumi.decodeString,
      ),
      targetNetworkId: pulumi.decodeOptionalInput(
        map['targetNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
