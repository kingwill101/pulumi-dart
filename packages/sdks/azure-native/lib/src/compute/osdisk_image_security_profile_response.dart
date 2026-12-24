// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains security profile for an OS disk image.
class const OSDiskImageSecurityProfileResponse({
  /// confidential VM encryption types
  final pulumi.Input<String?>? confidentialVMEncryptionType,

  /// secure VM disk encryption set id
  final pulumi.Input<String?>? secureVMDiskEncryptionSetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidentialVMEncryptionType': ?confidentialVMEncryptionType,
      'secureVMDiskEncryptionSetId': ?secureVMDiskEncryptionSetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidentialVMEncryptionType: pulumi.decodeOptionalInput(
        map['confidentialVMEncryptionType'],
        pulumi.decodeString,
      ),
      secureVMDiskEncryptionSetId: pulumi.decodeOptionalInput(
        map['secureVMDiskEncryptionSetId'],
        pulumi.decodeString,
      ),
    );
  }
}
