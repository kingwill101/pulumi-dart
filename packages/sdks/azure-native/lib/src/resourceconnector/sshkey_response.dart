// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Appliance SSHKey definition.
class const SSHKeyResponse({
  /// User Private Key.
  final pulumi.Input<String?>? privateKey,

  /// User Public Key.
  final pulumi.Input<String?>? publicKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateKey': ?privateKey,
      'publicKey': ?publicKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      publicKey: pulumi.decodeOptionalInput(
        map['publicKey'],
        pulumi.decodeString,
      ),
    );
  }
}
