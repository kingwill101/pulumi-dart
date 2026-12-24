// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ServerKey resources.
class const ServerKeyState({
  /// The URL to a Key Vault Key.
  final pulumi.Input<String?>? keyVaultKeyId,

  /// The ID of the PostgreSQL Server. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? serverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultKeyId': ?keyVaultKeyId,
      'serverId': ?serverId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultKeyId: pulumi.decodeOptionalInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      serverId: pulumi.decodeOptionalInput(
        map['serverId'],
        pulumi.decodeString,
      ),
    );
  }
}
