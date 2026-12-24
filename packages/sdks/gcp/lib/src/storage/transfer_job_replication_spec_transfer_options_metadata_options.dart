// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TransferJobReplicationSpecTransferOptionsMetadataOptions({
  /// Specifies how each object's ACLs should be preserved for transfers between Google Cloud Storage buckets.
  final pulumi.Input<String?>? acl,

  /// Specifies how each file's POSIX group ID (GID) attribute should be handled by the transfer.
  final pulumi.Input<String?>? gid,

  /// Specifies how each object's Cloud KMS customer-managed encryption key (CMEK) is preserved for transfers between Google Cloud Storage buckets.
  final pulumi.Input<String?>? kmsKey,

  /// Specifies how each file's mode attribute should be handled by the transfer.
  final pulumi.Input<String?>? mode,

  /// Specifies the storage class to set on objects being transferred to Google Cloud Storage buckets.
  final pulumi.Input<String?>? storageClass,

  /// Specifies how symlinks should be handled by the transfer.
  final pulumi.Input<String?>? symlink,

  /// Specifies how each object's temporary hold status should be preserved for transfers between Google Cloud Storage buckets.
  final pulumi.Input<String?>? temporaryHold,

  /// Specifies how each object's timeCreated metadata is preserved for transfers.
  final pulumi.Input<String?>? timeCreated,

  /// Specifies how each file's POSIX user ID (UID) attribute should be handled by the transfer.
  final pulumi.Input<String?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acl': ?acl,
      'gid': ?gid,
      'kmsKey': ?kmsKey,
      'mode': ?mode,
      'storageClass': ?storageClass,
      'symlink': ?symlink,
      'temporaryHold': ?temporaryHold,
      'timeCreated': ?timeCreated,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acl: pulumi.decodeOptionalInput(map['acl'], pulumi.decodeString),
      gid: pulumi.decodeOptionalInput(map['gid'], pulumi.decodeString),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      storageClass: pulumi.decodeOptionalInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
      symlink: pulumi.decodeOptionalInput(map['symlink'], pulumi.decodeString),
      temporaryHold: pulumi.decodeOptionalInput(
        map['temporaryHold'],
        pulumi.decodeString,
      ),
      timeCreated: pulumi.decodeOptionalInput(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
