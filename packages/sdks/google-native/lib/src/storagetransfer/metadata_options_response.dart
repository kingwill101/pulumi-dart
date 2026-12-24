// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the metadata options for running a transfer.
class const MetadataOptionsResponse({
  /// Specifies how each object's ACLs should be preserved for transfers between Google Cloud Storage buckets. If unspecified, the default behavior is the same as ACL_DESTINATION_BUCKET_DEFAULT.
  required final pulumi.Input<String> acl,

  /// Specifies how each file's POSIX group ID (GID) attribute should be handled by the transfer. By default, GID is not preserved. Only applicable to transfers involving POSIX file systems, and ignored for other transfers.
  required final pulumi.Input<String> gid,

  /// Specifies how each object's Cloud KMS customer-managed encryption key (CMEK) is preserved for transfers between Google Cloud Storage buckets. If unspecified, the default behavior is the same as KMS_KEY_DESTINATION_BUCKET_DEFAULT.
  required final pulumi.Input<String> kmsKey,

  /// Specifies how each file's mode attribute should be handled by the transfer. By default, mode is not preserved. Only applicable to transfers involving POSIX file systems, and ignored for other transfers.
  required final pulumi.Input<String> mode,

  /// Specifies the storage class to set on objects being transferred to Google Cloud Storage buckets. If unspecified, the default behavior is the same as STORAGE_CLASS_DESTINATION_BUCKET_DEFAULT.
  required final pulumi.Input<String> storageClass,

  /// Specifies how symlinks should be handled by the transfer. By default, symlinks are not preserved. Only applicable to transfers involving POSIX file systems, and ignored for other transfers.
  required final pulumi.Input<String> symlink,

  /// Specifies how each object's temporary hold status should be preserved for transfers between Google Cloud Storage buckets. If unspecified, the default behavior is the same as TEMPORARY_HOLD_PRESERVE.
  required final pulumi.Input<String> temporaryHold,

  /// Specifies how each object's `timeCreated` metadata is preserved for transfers between Google Cloud Storage buckets. If unspecified, the default behavior is the same as TIME_CREATED_SKIP.
  required final pulumi.Input<String> timeCreated,

  /// Specifies how each file's POSIX user ID (UID) attribute should be handled by the transfer. By default, UID is not preserved. Only applicable to transfers involving POSIX file systems, and ignored for other transfers.
  required final pulumi.Input<String> uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acl': acl,
      'gid': gid,
      'kmsKey': kmsKey,
      'mode': mode,
      'storageClass': storageClass,
      'symlink': symlink,
      'temporaryHold': temporaryHold,
      'timeCreated': timeCreated,
      'uid': uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acl: pulumi.decodeInput(map['acl'], pulumi.decodeString),
      gid: pulumi.decodeInput(map['gid'], pulumi.decodeString),
      kmsKey: pulumi.decodeInput(map['kmsKey'], pulumi.decodeString),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      storageClass: pulumi.decodeInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
      symlink: pulumi.decodeInput(map['symlink'], pulumi.decodeString),
      temporaryHold: pulumi.decodeInput(
        map['temporaryHold'],
        pulumi.decodeString,
      ),
      timeCreated: pulumi.decodeInput(map['timeCreated'], pulumi.decodeString),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
    );
  }
}
