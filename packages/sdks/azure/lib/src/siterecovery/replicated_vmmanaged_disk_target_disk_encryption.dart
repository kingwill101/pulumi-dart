// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replicated_vmmanaged_disk_target_disk_encryption_disk_encryption_key.dart';
import 'replicated_vmmanaged_disk_target_disk_encryption_key_encryption_key.dart';

class const ReplicatedVMManagedDiskTargetDiskEncryption({
  /// A `diskEncryptionKey` block as defined below.
  required final pulumi.Input<
    ReplicatedVMManagedDiskTargetDiskEncryptionDiskEncryptionKey
  >
  diskEncryptionKey,

  /// A `keyEncryptionKey` block as defined below.
  final pulumi.Input<
    ReplicatedVMManagedDiskTargetDiskEncryptionKeyEncryptionKey?
  >?
  keyEncryptionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionKey':
          pulumi.Input.mapInputValue<
            ReplicatedVMManagedDiskTargetDiskEncryptionDiskEncryptionKey,
            Map<String, dynamic>
          >(diskEncryptionKey, (value) => value.toMap()),
      'keyEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicatedVMManagedDiskTargetDiskEncryptionKeyEncryptionKey,
            Map<String, dynamic>
          >(keyEncryptionKey, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionKey: pulumi.decodeObjectInput(
        map['diskEncryptionKey'],
        ReplicatedVMManagedDiskTargetDiskEncryptionDiskEncryptionKey.fromMap,
      ),
      keyEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['keyEncryptionKey'],
        ReplicatedVMManagedDiskTargetDiskEncryptionKeyEncryptionKey.fromMap,
      ),
    );
  }
}
