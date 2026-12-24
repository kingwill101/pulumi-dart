// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_source_auth_secret.dart';

class const PoolSourceAuth({
  /// Defines the secret used for authenticated access to the storage source.
  final pulumi.Input<PoolSourceAuthSecret?>? secret,

  /// Configures the type of authentication mechanism to be used on the storage source connection.
  required final pulumi.Input<String> type,

  /// Sets the username for authenticating access to the storage source.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secret':
          ?pulumi.Input.mapOptionalInputValue<
            PoolSourceAuthSecret,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
      'type': type,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secret: pulumi.decodeOptionalObjectInput(
        map['secret'],
        PoolSourceAuthSecret.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
