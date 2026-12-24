// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkMapping resources.
class const NetworkMappingState({
  /// The name of the network mapping. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the vault that should be updated. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? recoveryVaultName,

  /// Name of the resource group where the vault that should be updated is located. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The id of the primary network. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sourceNetworkId,

  /// Specifies the ASR fabric where mapping should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sourceRecoveryFabricName,

  /// The id of the recovery network. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? targetNetworkId,

  /// The Azure Site Recovery fabric object corresponding to the recovery Azure region. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? targetRecoveryFabricName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'recoveryVaultName': ?recoveryVaultName,
      'resourceGroupName': ?resourceGroupName,
      'sourceNetworkId': ?sourceNetworkId,
      'sourceRecoveryFabricName': ?sourceRecoveryFabricName,
      'targetNetworkId': ?targetNetworkId,
      'targetRecoveryFabricName': ?targetRecoveryFabricName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recoveryVaultName: pulumi.decodeOptionalInput(
        map['recoveryVaultName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceNetworkId: pulumi.decodeOptionalInput(
        map['sourceNetworkId'],
        pulumi.decodeString,
      ),
      sourceRecoveryFabricName: pulumi.decodeOptionalInput(
        map['sourceRecoveryFabricName'],
        pulumi.decodeString,
      ),
      targetNetworkId: pulumi.decodeOptionalInput(
        map['targetNetworkId'],
        pulumi.decodeString,
      ),
      targetRecoveryFabricName: pulumi.decodeOptionalInput(
        map['targetRecoveryFabricName'],
        pulumi.decodeString,
      ),
    );
  }
}
