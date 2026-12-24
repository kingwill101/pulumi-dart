// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSshKeysSshKey({
  /// Fingerprint of the SSH Key.
  required final pulumi.Input<String> fingerprint,

  /// ID of the SSH Key.
  required final pulumi.Input<int> id,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// Name of the SSH Key.
  required final pulumi.Input<String> name,

  /// Public key of the SSH Key pair.
  required final pulumi.Input<String> publicKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fingerprint': fingerprint,
      'id': id,
      'labels': labels,
      'name': name,
      'publicKey': publicKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fingerprint: pulumi.decodeInput(map['fingerprint'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      publicKey: pulumi.decodeInput(map['publicKey'], pulumi.decodeString),
    );
  }
}
