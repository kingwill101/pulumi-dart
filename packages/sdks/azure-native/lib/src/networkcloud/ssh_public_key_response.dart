// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SshPublicKeyResponse({
  /// The SSH public key data.
  required final pulumi.Input<String> keyData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyData': keyData};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyData: pulumi.decodeInput(map['keyData'], pulumi.decodeString),
    );
  }
}
