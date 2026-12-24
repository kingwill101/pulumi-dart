// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_entity_reference_response.dart';
import 'restore_point_encryption_response.dart';

/// Disk Restore Point details.
class const DiskRestorePointAttributesResponse({
  /// Encryption at rest settings for disk restore point. It is an optional property that can be specified in the input while creating a restore point.
  final pulumi.Input<RestorePointEncryptionResponse?>? encryption,

  /// Resource Id
  required final pulumi.Input<String> id,

  /// Resource Id of the source disk restore point.
  final pulumi.Input<ApiEntityReferenceResponse?>? sourceDiskRestorePoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            RestorePointEncryptionResponse,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'id': id,
      'sourceDiskRestorePoint':
          ?pulumi.Input.mapOptionalInputValue<
            ApiEntityReferenceResponse,
            Map<String, dynamic>
          >(sourceDiskRestorePoint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        RestorePointEncryptionResponse.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      sourceDiskRestorePoint: pulumi.decodeOptionalObjectInput(
        map['sourceDiskRestorePoint'],
        ApiEntityReferenceResponse.fromMap,
      ),
    );
  }
}
