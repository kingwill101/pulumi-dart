// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains the security related information for the resource.
class const DiskSecurityProfileResponse({
  /// ResourceId of the disk encryption set associated to Confidential VM supported disk encrypted with customer managed key
  final pulumi.Input<String?>? secureVMDiskEncryptionSetId,

  /// Specifies the SecurityType of the VM. Applicable for OS disks only.
  final pulumi.Input<String?>? securityType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secureVMDiskEncryptionSetId': ?secureVMDiskEncryptionSetId,
      'securityType': ?securityType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secureVMDiskEncryptionSetId: pulumi.decodeOptionalInput(
        map['secureVMDiskEncryptionSetId'],
        pulumi.decodeString,
      ),
      securityType: pulumi.decodeOptionalInput(
        map['securityType'],
        pulumi.decodeString,
      ),
    );
  }
}
