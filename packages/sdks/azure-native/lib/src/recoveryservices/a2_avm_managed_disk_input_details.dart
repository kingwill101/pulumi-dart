// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_encryption_info.dart';

/// A2A managed disk input details.
class const A2AVmManagedDiskInputDetails({
  /// The recovery disk encryption information (for one / single pass flows).
  final pulumi.Input<DiskEncryptionInfo?>? diskEncryptionInfo,

  /// The disk Id.
  required final pulumi.Input<String> diskId,

  /// The primary staging storage account Arm Id.
  required final pulumi.Input<String> primaryStagingAzureStorageAccountId,

  /// The recovery disk encryption set Id.
  final pulumi.Input<String?>? recoveryDiskEncryptionSetId,

  /// The replica disk type. Its an optional value and will be same as source disk type if not user provided.
  final pulumi.Input<String?>? recoveryReplicaDiskAccountType,

  /// The target resource group Arm Id.
  required final pulumi.Input<String> recoveryResourceGroupId,

  /// The target disk type after failover. Its an optional value and will be same as source disk type if not user provided.
  final pulumi.Input<String?>? recoveryTargetDiskAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionInfo':
          ?pulumi.Input.mapOptionalInputValue<
            DiskEncryptionInfo,
            Map<String, dynamic>
          >(diskEncryptionInfo, (value) => value.toMap()),
      'diskId': diskId,
      'primaryStagingAzureStorageAccountId':
          primaryStagingAzureStorageAccountId,
      'recoveryDiskEncryptionSetId': ?recoveryDiskEncryptionSetId,
      'recoveryReplicaDiskAccountType': ?recoveryReplicaDiskAccountType,
      'recoveryResourceGroupId': recoveryResourceGroupId,
      'recoveryTargetDiskAccountType': ?recoveryTargetDiskAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionInfo: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionInfo'],
        DiskEncryptionInfo.fromMap,
      ),
      diskId: pulumi.decodeInput(map['diskId'], pulumi.decodeString),
      primaryStagingAzureStorageAccountId: pulumi.decodeInput(
        map['primaryStagingAzureStorageAccountId'],
        pulumi.decodeString,
      ),
      recoveryDiskEncryptionSetId: pulumi.decodeOptionalInput(
        map['recoveryDiskEncryptionSetId'],
        pulumi.decodeString,
      ),
      recoveryReplicaDiskAccountType: pulumi.decodeOptionalInput(
        map['recoveryReplicaDiskAccountType'],
        pulumi.decodeString,
      ),
      recoveryResourceGroupId: pulumi.decodeInput(
        map['recoveryResourceGroupId'],
        pulumi.decodeString,
      ),
      recoveryTargetDiskAccountType: pulumi.decodeOptionalInput(
        map['recoveryTargetDiskAccountType'],
        pulumi.decodeString,
      ),
    );
  }
}
