// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_entity_reference.dart';
import 'restore_point_encryption.dart';

/// Disk Restore Point details.
class const DiskRestorePointAttributes({
  /// Encryption at rest settings for disk restore point. It is an optional property that can be specified in the input while creating a restore point.
  final pulumi.Input<RestorePointEncryption?>? encryption,

  /// Resource Id of the source disk restore point.
  final pulumi.Input<ApiEntityReference?>? sourceDiskRestorePoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            RestorePointEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'sourceDiskRestorePoint':
          ?pulumi.Input.mapOptionalInputValue<
            ApiEntityReference,
            Map<String, dynamic>
          >(sourceDiskRestorePoint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        RestorePointEncryption.fromMap,
      ),
      sourceDiskRestorePoint: pulumi.decodeOptionalObjectInput(
        map['sourceDiskRestorePoint'],
        ApiEntityReference.fromMap,
      ),
    );
  }
}
