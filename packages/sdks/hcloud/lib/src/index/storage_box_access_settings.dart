// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StorageBoxAccessSettings({
  /// Whether access from outside the Hetzner network is allowed.
  final pulumi.Input<bool?>? reachableExternally,

  /// Whether the Samba subsystem is enabled.
  final pulumi.Input<bool?>? sambaEnabled,

  /// Whether the SSH subsystem is enabled.
  final pulumi.Input<bool?>? sshEnabled,

  /// Whether the WebDAV subsystem is enabled.
  final pulumi.Input<bool?>? webdavEnabled,

  /// Whether the ZFS snapshot folder is visible.
  final pulumi.Input<bool?>? zfsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reachableExternally': ?reachableExternally,
      'sambaEnabled': ?sambaEnabled,
      'sshEnabled': ?sshEnabled,
      'webdavEnabled': ?webdavEnabled,
      'zfsEnabled': ?zfsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reachableExternally: pulumi.decodeOptionalInput(
        map['reachableExternally'],
        pulumi.decodeBool,
      ),
      sambaEnabled: pulumi.decodeOptionalInput(
        map['sambaEnabled'],
        pulumi.decodeBool,
      ),
      sshEnabled: pulumi.decodeOptionalInput(
        map['sshEnabled'],
        pulumi.decodeBool,
      ),
      webdavEnabled: pulumi.decodeOptionalInput(
        map['webdavEnabled'],
        pulumi.decodeBool,
      ),
      zfsEnabled: pulumi.decodeOptionalInput(
        map['zfsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
