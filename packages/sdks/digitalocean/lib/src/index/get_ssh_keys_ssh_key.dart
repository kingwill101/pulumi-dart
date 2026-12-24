// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSshKeysSshKey({
  /// The fingerprint of the public key of the ssh key.
  required final pulumi.Input<String> fingerprint,

  /// The ID of the ssh key.
  required final pulumi.Input<int> id,

  /// The name of the ssh key.
  required final pulumi.Input<String> name,

  /// The public key of the ssh key.
  required final pulumi.Input<String> publicKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fingerprint': fingerprint,
      'id': id,
      'name': name,
      'publicKey': publicKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fingerprint: pulumi.decodeInput(map['fingerprint'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicKey: pulumi.decodeInput(map['publicKey'], pulumi.decodeString),
    );
  }
}
