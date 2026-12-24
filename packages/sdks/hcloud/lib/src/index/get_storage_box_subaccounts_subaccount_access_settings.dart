// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStorageBoxSubaccountsSubaccountAccessSettings({
  /// Whether access from outside the Hetzner network is allowed.
  required final pulumi.Input<bool> reachableExternally,

  /// Whether the Subaccount is read-only.
  required final pulumi.Input<bool> readonly,

  /// Whether the Samba subsystem is enabled.
  required final pulumi.Input<bool> sambaEnabled,

  /// Whether the SSH subsystem is enabled.
  required final pulumi.Input<bool> sshEnabled,

  /// Whether the WebDAV subsystem is enabled.
  required final pulumi.Input<bool> webdavEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reachableExternally': reachableExternally,
      'readonly': readonly,
      'sambaEnabled': sambaEnabled,
      'sshEnabled': sshEnabled,
      'webdavEnabled': webdavEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reachableExternally: pulumi.decodeInput(
        map['reachableExternally'],
        pulumi.decodeBool,
      ),
      readonly: pulumi.decodeInput(map['readonly'], pulumi.decodeBool),
      sambaEnabled: pulumi.decodeInput(map['sambaEnabled'], pulumi.decodeBool),
      sshEnabled: pulumi.decodeInput(map['sshEnabled'], pulumi.decodeBool),
      webdavEnabled: pulumi.decodeInput(
        map['webdavEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
