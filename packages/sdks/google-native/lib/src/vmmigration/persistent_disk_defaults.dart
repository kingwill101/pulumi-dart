// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption.dart';
import 'persistent_disk_defaults_disk_type.dart';
import 'vm_attachment_details.dart';

/// Details for creation of a Persistent Disk.
class const PersistentDiskDefaults({
  /// A map of labels to associate with the Persistent Disk.
  final pulumi.Input<Map<String, String>?>? additionalLabels,

  /// Optional. The name of the Persistent Disk to create.
  final pulumi.Input<String?>? diskName,

  /// The disk type to use.
  final pulumi.Input<PersistentDiskDefaultsDiskType?>? diskType,

  /// Optional. The encryption to apply to the disk.
  final pulumi.Input<Encryption?>? encryption,

  /// The ordinal number of the source VM disk.
  required final pulumi.Input<int> sourceDiskNumber,

  /// Optional. Details for attachment of the disk to a VM. Used when the disk is set to be attacked to a target VM.
  final pulumi.Input<VmAttachmentDetails?>? vmAttachmentDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLabels': ?additionalLabels,
      'diskName': ?diskName,
      'diskType':
          ?pulumi.Input.mapOptionalInputValue<
            PersistentDiskDefaultsDiskType,
            String
          >(diskType, (value) => value.wireValue),
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<Encryption, Map<String, dynamic>>(
            encryption,
            (value) => value.toMap(),
          ),
      'sourceDiskNumber': sourceDiskNumber,
      'vmAttachmentDetails':
          ?pulumi.Input.mapOptionalInputValue<
            VmAttachmentDetails,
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
        PersistentDiskDefaultsDiskType.fromValue,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        Encryption.fromMap,
      ),
      sourceDiskNumber: pulumi.decodeInput(
        map['sourceDiskNumber'],
        pulumi.decodeInt,
      ),
      vmAttachmentDetails: pulumi.decodeOptionalObjectInput(
        map['vmAttachmentDetails'],
        VmAttachmentDetails.fromMap,
      ),
    );
  }
}
