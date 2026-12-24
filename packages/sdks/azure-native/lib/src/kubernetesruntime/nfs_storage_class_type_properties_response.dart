// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of NFS StorageClass
class const NfsStorageClassTypePropertiesResponse({
  /// Mounted folder permissions. Default is 0. If set as non-zero, driver will perform `chmod` after mount
  final pulumi.Input<String?>? mountPermissions,

  /// The action to take when a NFS volume is deleted. Default is Delete
  final pulumi.Input<String?>? onDelete,

  /// NFS Server
  required final pulumi.Input<String> server,

  /// NFS share
  required final pulumi.Input<String> share,

  /// Sub directory under share. If the sub directory doesn't exist, driver will create it
  final pulumi.Input<String?>? subDir,

  /// Type of a storage class
  /// Expected value is 'NFS'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountPermissions': ?mountPermissions,
      'onDelete': ?onDelete,
      'server': server,
      'share': share,
      'subDir': ?subDir,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPermissions: pulumi.decodeOptionalInput(
        map['mountPermissions'],
        pulumi.decodeString,
      ),
      onDelete: pulumi.decodeOptionalInput(
        map['onDelete'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
      share: pulumi.decodeInput(map['share'], pulumi.decodeString),
      subDir: pulumi.decodeOptionalInput(map['subDir'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
