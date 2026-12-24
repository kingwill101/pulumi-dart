// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_encryption_target.dart';

/// The disk encryption configuration applied on compute nodes in the pool. Disk encryption configuration is not supported on Linux pool created with Virtual Machine Image or Azure Compute Gallery Image.
class const DiskEncryptionConfiguration({
  /// On Linux pool, only "TemporaryDisk" is supported; on Windows pool, "OsDisk" and "TemporaryDisk" must be specified.
  final pulumi.Input<List<DiskEncryptionTarget>?>? targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiskEncryptionTarget>,
            List<String>
          >(
            targets,
            (value) => pulumi.Input.encodeList<DiskEncryptionTarget, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) => pulumi.decodeEnumList(value, DiskEncryptionTarget.fromValue),
      ),
    );
  }
}
