// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_account_type.dart';
import 'vmdisk_security_profile.dart';

/// The managed disk parameters.
class const ManagedDisk({
  /// Specifies the security profile settings for the managed disk. **Note**: It can only be set for Confidential VMs and is required when using Confidential VMs.
  final pulumi.Input<VMDiskSecurityProfile?>? securityProfile,

  /// The storage account type for use in creating data disks or OS disk.
  final pulumi.Input<StorageAccountType?>? storageAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VMDiskSecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'storageAccountType':
          ?pulumi.Input.mapOptionalInputValue<StorageAccountType, String>(
            storageAccountType,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        VMDiskSecurityProfile.fromMap,
      ),
      storageAccountType: pulumi.decodeEnumOptionalInput(
        map['storageAccountType'],
        StorageAccountType.fromValue,
      ),
    );
  }
}
