// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_vmmigration_v1alpha1.dart';
import 'persistent_disk_defaults_disk_type_vmmigration_v1alpha1.dart';
import 'vm_attachment_details_vmmigration_v1alpha1.dart';

/// Details for creation of a Persistent Disk.
class const PersistentDiskDefaultsVmmigrationV1alpha1({
  /// A map of labels to associate with the Persistent Disk.
  final pulumi.Input<Map<String, String>?>? additionalLabels,

  /// Optional. The name of the Persistent Disk to create.
  final pulumi.Input<String?>? diskName,

  /// The disk type to use.
  final pulumi.Input<PersistentDiskDefaultsDiskTypeVmmigrationV1alpha1?>?
  diskType,

  /// Optional. The encryption to apply to the disk.
  final pulumi.Input<EncryptionVmmigrationV1alpha1?>? encryption,

  /// The ordinal number of the source VM disk.
  required final pulumi.Input<int> sourceDiskNumber,

  /// Optional. Details for attachment of the disk to a VM. Used when the disk is set to be attacked to a target VM.
  final pulumi.Input<VmAttachmentDetailsVmmigrationV1alpha1?>?
  vmAttachmentDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLabels': ?additionalLabels,
      'diskName': ?diskName,
      'diskType':
          ?pulumi.Input.mapOptionalInputValue<
            PersistentDiskDefaultsDiskTypeVmmigrationV1alpha1,
            String
          >(diskType, (value) => value.wireValue),
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionVmmigrationV1alpha1,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'sourceDiskNumber': sourceDiskNumber,
      'vmAttachmentDetails':
          ?pulumi.Input.mapOptionalInputValue<
            VmAttachmentDetailsVmmigrationV1alpha1,
            Map<String, dynamic>
          >(vmAttachmentDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLabels: pulumi.decodeOptionalInput(
        map['additionalLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      diskName: pulumi.decodeOptionalInput(
        map['diskName'],
        pulumi.decodeString,
      ),
      diskType: pulumi.decodeEnumOptionalInput(
        map['diskType'],
        PersistentDiskDefaultsDiskTypeVmmigrationV1alpha1.fromValue,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        EncryptionVmmigrationV1alpha1.fromMap,
      ),
      sourceDiskNumber: pulumi.decodeInput(
        map['sourceDiskNumber'],
        pulumi.decodeInt,
      ),
      vmAttachmentDetails: pulumi.decodeOptionalObjectInput(
        map['vmAttachmentDetails'],
        VmAttachmentDetailsVmmigrationV1alpha1.fromMap,
      ),
    );
  }
}
