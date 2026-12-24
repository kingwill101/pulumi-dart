// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_postgresql_server_key_server_key_args_doc}
/// The set of arguments for ServerKey.
/// {@endtemplate}
/// {@macro pulumi_postgresql_server_key_server_key_args_doc}
class const ServerKeyArgs({
  /// The URL to a Key Vault Key.
  required final pulumi.Input<String> keyVaultKeyId,

  /// The ID of the PostgreSQL Server. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultKeyId': keyVaultKeyId,
      'serverId': serverId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultKeyId: pulumi.decodeInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeString),
    );
  }
}
