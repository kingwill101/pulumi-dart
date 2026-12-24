// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SshKey resources.
class const SshKeyState({
  /// Fingerprint of the SSH public key.
  final pulumi.Input<String?>? fingerprint,

  /// User-defined [labels](https://docs.hetzner.cloud/reference/cloud#labels) (key-value pairs) for the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the SSH Key.
  final pulumi.Input<String?>? name,

  /// Public key of the SSH Key pair. If this is a file, it can be read using the `file` interpolation function.
  final pulumi.Input<String?>? publicKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fingerprint': ?fingerprint,
      'labels': ?labels,
      'name': ?name,
      'publicKey': ?publicKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fingerprint: pulumi.decodeOptionalInput(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicKey: pulumi.decodeOptionalInput(
        map['publicKey'],
        pulumi.decodeString,
      ),
    );
  }
}
