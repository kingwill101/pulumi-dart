// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmdisk_security_profile_response.dart';

/// The managed disk parameters.
class const ManagedDiskResponse({
  /// Specifies the security profile settings for the managed disk. **Note**: It can only be set for Confidential VMs and is required when using Confidential VMs.
  final pulumi.Input<VMDiskSecurityProfileResponse?>? securityProfile,

  /// The storage account type for use in creating data disks or OS disk.
  final pulumi.Input<String?>? storageAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VMDiskSecurityProfileResponse,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'storageAccountType': ?storageAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        VMDiskSecurityProfileResponse.fromMap,
      ),
      storageAccountType: pulumi.decodeOptionalInput(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
    );
  }
}
