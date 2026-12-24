// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_encryption_set_parameters.dart';

/// Specifies the security profile settings for the managed disk. **Note:** It can
/// only be set for Confidential VMs.
class const VMDiskSecurityProfile({
  /// Specifies the customer managed disk encryption set resource id for the managed
  /// disk that is used for Customer Managed Key encrypted ConfidentialVM OS Disk and
  /// VMGuest blob.
  final pulumi.Input<DiskEncryptionSetParameters?>? diskEncryptionSet,

  /// Specifies the EncryptionType of the managed disk. It is set to
  /// DiskWithVMGuestState for encryption of the managed disk along with VMGuestState
  /// blob, VMGuestStateOnly for encryption of just the VMGuestState blob, and
  /// NonPersistedTPM for not persisting firmware state in the VMGuestState blob..
  /// **Note:** It can be set for only Confidential VMs.
  final pulumi.Input<dynamic>? securityEncryptionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionSet':
          ?pulumi.Input.mapOptionalInputValue<
            DiskEncryptionSetParameters,
            Map<String, dynamic>
          >(diskEncryptionSet, (value) => value.toMap()),
      'securityEncryptionType': ?securityEncryptionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionSet: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionSet'],
        DiskEncryptionSetParameters.fromMap,
      ),
      securityEncryptionType: pulumi.decodeOptionalInput(
        map['securityEncryptionType'],
        (value) => value,
      ),
    );
  }
}
