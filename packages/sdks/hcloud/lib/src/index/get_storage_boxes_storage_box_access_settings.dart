// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStorageBoxesStorageBoxAccessSettings({
  /// Whether access from outside the Hetzner network is allowed.
  required final pulumi.Input<bool> reachableExternally,

  /// Whether the Samba subsystem is enabled.
  required final pulumi.Input<bool> sambaEnabled,

  /// Whether the SSH subsystem is enabled.
  required final pulumi.Input<bool> sshEnabled,

  /// Whether the WebDAV subsystem is enabled.
  required final pulumi.Input<bool> webdavEnabled,

  /// Whether the ZFS snapshot folder is visible.
  required final pulumi.Input<bool> zfsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reachableExternally': reachableExternally,
      'sambaEnabled': sambaEnabled,
      'sshEnabled': sshEnabled,
      'webdavEnabled': webdavEnabled,
      'zfsEnabled': zfsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reachableExternally: pulumi.decodeInput(
        map['reachableExternally'],
        pulumi.decodeBool,
      ),
      sambaEnabled: pulumi.decodeInput(map['sambaEnabled'], pulumi.decodeBool),
      sshEnabled: pulumi.decodeInput(map['sshEnabled'], pulumi.decodeBool),
      webdavEnabled: pulumi.decodeInput(
        map['webdavEnabled'],
        pulumi.decodeBool,
      ),
      zfsEnabled: pulumi.decodeInput(map['zfsEnabled'], pulumi.decodeBool),
    );
  }
}
