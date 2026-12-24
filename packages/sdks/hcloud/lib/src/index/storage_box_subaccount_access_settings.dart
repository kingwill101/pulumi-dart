// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StorageBoxSubaccountAccessSettings({
  /// Whether access from outside the Hetzner network is allowed.
  final pulumi.Input<bool?>? reachableExternally,

  /// Whether the Subaccount is read-only.
  final pulumi.Input<bool?>? readonly,

  /// Whether the Samba subsystem is enabled.
  final pulumi.Input<bool?>? sambaEnabled,

  /// Whether the SSH subsystem is enabled.
  final pulumi.Input<bool?>? sshEnabled,

  /// Whether the WebDAV subsystem is enabled.
  final pulumi.Input<bool?>? webdavEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reachableExternally': ?reachableExternally,
      'readonly': ?readonly,
      'sambaEnabled': ?sambaEnabled,
      'sshEnabled': ?sshEnabled,
      'webdavEnabled': ?webdavEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reachableExternally: pulumi.decodeOptionalInput(
        map['reachableExternally'],
        pulumi.decodeBool,
      ),
      readonly: pulumi.decodeOptionalInput(map['readonly'], pulumi.decodeBool),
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
    );
  }
}
