// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'osdisk_image_security_profile.dart';

/// Contains encryption settings for an OS disk image.
class const OSDiskImageEncryption({
  /// A relative URI containing the resource ID of the disk encryption set.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// This property specifies the security profile of an OS disk image.
  final pulumi.Input<OSDiskImageSecurityProfile?>? securityProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            OSDiskImageSecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        OSDiskImageSecurityProfile.fromMap,
      ),
    );
  }
}
