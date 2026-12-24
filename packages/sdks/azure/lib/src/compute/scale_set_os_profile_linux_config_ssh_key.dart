// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScaleSetOsProfileLinuxConfigSshKey({
  /// The Public SSH Key which should be written to the `path` defined above.
  ///
  /// &gt; **Note:** Azure only supports RSA SSH2 key signatures of at least 2048 bits in length
  ///
  /// &gt; **NOTE:** Rather than defining this in-line you can source this from a local file using the `file` function - for example `keyData = file("~/.ssh/id_rsa.pub")`.
  final pulumi.Input<String?>? keyData,

  /// The path of the destination file on the virtual machine
  ///
  /// &gt; **NOTE:** Due to a limitation in the Azure VM Agent the only allowed `path` is `/home/{username}/.ssh/authorized_keys`.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyData': ?keyData, 'path': path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyData: pulumi.decodeOptionalInput(map['keyData'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
