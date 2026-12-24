// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SshKey resources.
class const SshKeyState({
  /// The fingerprint of the SSH key
  final pulumi.Input<String?>? fingerprint,

  /// The name of the SSH key for identification
  final pulumi.Input<String?>? name,

  /// The public key. If this is a file, it
  /// can be read using the file interpolation function
  final pulumi.Input<String?>? publicKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fingerprint': ?fingerprint,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicKey: pulumi.decodeOptionalInput(
        map['publicKey'],
        pulumi.decodeString,
      ),
    );
  }
}
