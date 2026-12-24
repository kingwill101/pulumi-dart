// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_response_vmmigration_v1alpha1.dart';
import 'vm_attachment_details_response_vmmigration_v1alpha1.dart';

/// Details for creation of a Persistent Disk.
class const PersistentDiskDefaultsResponseVmmigrationV1alpha1({
  /// A map of labels to associate with the Persistent Disk.
  required final pulumi.Input<Map<String, String>> additionalLabels,

  /// Optional. The name of the Persistent Disk to create.
  required final pulumi.Input<String> diskName,

  /// The disk type to use.
  required final pulumi.Input<String> diskType,

  /// Optional. The encryption to apply to the disk.
  required final pulumi.Input<EncryptionResponseVmmigrationV1alpha1> encryption,

  /// The ordinal number of the source VM disk.
  required final pulumi.Input<int> sourceDiskNumber,

  /// Optional. Details for attachment of the disk to a VM. Used when the disk is set to be attacked to a target VM.
  required final pulumi.Input<VmAttachmentDetailsResponseVmmigrationV1alpha1>
  vmAttachmentDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLabels': additionalLabels,
      'diskName': diskName,
      'diskType': diskType,
      'encryption':
          pulumi.Input.mapInputValue<
            EncryptionResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'sourceDiskNumber': sourceDiskNumber,
      'vmAttachmentDetails':
          pulumi.Input.mapInputValue<
            VmAttachmentDetailsResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(vmAttachmentDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLabels: pulumi.decodeInput(
        map['additionalLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      diskName: pulumi.decodeInput(map['diskName'], pulumi.decodeString),
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      encryption: pulumi.decodeObjectInput(
        map['encryption'],
        EncryptionResponseVmmigrationV1alpha1.fromMap,
      ),
      sourceDiskNumber: pulumi.decodeInput(
        map['sourceDiskNumber'],
        pulumi.decodeInt,
      ),
      vmAttachmentDetails: pulumi.decodeObjectInput(
        map['vmAttachmentDetails'],
        VmAttachmentDetailsResponseVmmigrationV1alpha1.fromMap,
      ),
    );
  }
}
