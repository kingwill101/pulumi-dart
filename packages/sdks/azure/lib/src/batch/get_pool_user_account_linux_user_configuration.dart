// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPoolUserAccountLinuxUserConfiguration({
  /// The user ID of the user account.
  required final pulumi.Input<int> gid,

  /// The SSH private key for the user account.
  required final pulumi.Input<String> sshPrivateKey,

  /// The group ID for the user account.
  required final pulumi.Input<int> uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gid': gid,
      'sshPrivateKey': sshPrivateKey,
      'uid': uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gid: pulumi.decodeInput(map['gid'], pulumi.decodeInt),
      sshPrivateKey: pulumi.decodeInput(
        map['sshPrivateKey'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeInt),
    );
  }
}
