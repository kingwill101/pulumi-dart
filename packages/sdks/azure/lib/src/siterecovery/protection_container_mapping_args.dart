// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'protection_container_mapping_automatic_update.dart';

/// {@template pulumi_siterecovery_protection_container_mapping_protection_container_mapping_args_doc}
/// The set of arguments for ProtectionContainerMapping.
/// {@endtemplate}
/// {@macro pulumi_siterecovery_protection_container_mapping_protection_container_mapping_args_doc}
class const ProtectionContainerMappingArgs({
  /// a `automaticUpdate` block defined as below.
  final pulumi.Input<ProtectionContainerMappingAutomaticUpdate?>?
  automaticUpdate,

  /// The name of the protection container mapping. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Name of fabric that should contains the protection container to map. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoveryFabricName,

  /// Id of the policy to use for this mapping. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoveryReplicationPolicyId,

  /// Name of the source protection container to map. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoverySourceProtectionContainerName,

  /// Id of target protection container to map to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoveryTargetProtectionContainerId,

  /// The name of the vault that should be updated. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoveryVaultName,

  /// Name of the resource group where the vault that should be updated is located. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticUpdate':
          ?pulumi.Input.mapOptionalInputValue<
            ProtectionContainerMappingAutomaticUpdate,
            Map<String, dynamic>
          >(automaticUpdate, (value) => value.toMap()),
      'name': ?name,
      'recoveryFabricName': recoveryFabricName,
      'recoveryReplicationPolicyId': recoveryReplicationPolicyId,
      'recoverySourceProtectionContainerName':
          recoverySourceProtectionContainerName,
      'recoveryTargetProtectionContainerId':
          recoveryTargetProtectionContainerId,
      'recoveryVaultName': recoveryVaultName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticUpdate: pulumi.decodeOptionalObjectInput(
        map['automaticUpdate'],
        ProtectionContainerMappingAutomaticUpdate.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recoveryFabricName: pulumi.decodeInput(
        map['recoveryFabricName'],
        pulumi.decodeString,
      ),
      recoveryReplicationPolicyId: pulumi.decodeInput(
        map['recoveryReplicationPolicyId'],
        pulumi.decodeString,
      ),
      recoverySourceProtectionContainerName: pulumi.decodeInput(
        map['recoverySourceProtectionContainerName'],
        pulumi.decodeString,
      ),
      recoveryTargetProtectionContainerId: pulumi.decodeInput(
        map['recoveryTargetProtectionContainerId'],
        pulumi.decodeString,
      ),
      recoveryVaultName: pulumi.decodeInput(
        map['recoveryVaultName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
