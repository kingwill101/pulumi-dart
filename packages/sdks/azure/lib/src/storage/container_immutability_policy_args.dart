// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_container_immutability_policy_container_immutability_policy_args_doc}
/// The set of arguments for ContainerImmutabilityPolicy.
/// {@endtemplate}
/// {@macro pulumi_storage_container_immutability_policy_container_immutability_policy_args_doc}
class const ContainerImmutabilityPolicyArgs({
  /// The time interval in days that the data needs to be kept in a non-erasable and non-modifiable state.
  required final pulumi.Input<int> immutabilityPeriodInDays,

  /// Whether to lock this immutability policy. Cannot be set to `false` once the policy has been locked.
  ///
  /// &gt; **Note:** Once an Immutability Policy has been locked, it cannot be unlocked. After locking, it will only be possible to increase the value for `retentionPeriodInDays` up to 5 times for the lifetime of the policy. No other properties will be updateable. Furthermore, the Storage Container and the Storage Account in which it resides will become protected by the policy. It will no longer be possible to delete the Storage Container or the Storage Account. Please refer to [official documentation](https://learn.microsoft.com/en-us/azure/storage/blobs/immutable-policy-configure-container-scope?tabs=azure-portal#lock-a-time-based-retention-policy) for more information.
  final pulumi.Input<bool?>? locked,

  /// Whether to allow protected append writes to block and append blobs to the container. Defaults to `false`. Cannot be set with `protectedAppendWritesEnabled`.
  final pulumi.Input<bool?>? protectedAppendWritesAllEnabled,

  /// Whether to allow protected append writes to append blobs to the container. Defaults to `false`. Cannot be set with `protectedAppendWritesAllEnabled`.
  final pulumi.Input<bool?>? protectedAppendWritesEnabled,

  /// The Resource Manager ID of the Storage Container where this Immutability Policy should be applied. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageContainerResourceManagerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'immutabilityPeriodInDays': immutabilityPeriodInDays,
      'locked': ?locked,
      'protectedAppendWritesAllEnabled': ?protectedAppendWritesAllEnabled,
      'protectedAppendWritesEnabled': ?protectedAppendWritesEnabled,
      'storageContainerResourceManagerId': storageContainerResourceManagerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      immutabilityPeriodInDays: pulumi.decodeInput(
        map['immutabilityPeriodInDays'],
        pulumi.decodeInt,
      ),
      locked: pulumi.decodeOptionalInput(map['locked'], pulumi.decodeBool),
      protectedAppendWritesAllEnabled: pulumi.decodeOptionalInput(
        map['protectedAppendWritesAllEnabled'],
        pulumi.decodeBool,
      ),
      protectedAppendWritesEnabled: pulumi.decodeOptionalInput(
        map['protectedAppendWritesEnabled'],
        pulumi.decodeBool,
      ),
      storageContainerResourceManagerId: pulumi.decodeInput(
        map['storageContainerResourceManagerId'],
        pulumi.decodeString,
      ),
    );
  }
}
