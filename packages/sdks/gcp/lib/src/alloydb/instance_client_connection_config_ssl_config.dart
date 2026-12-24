// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceClientConnectionConfigSslConfig({
  /// SSL mode. Specifies client-server SSL/TLS connection behavior.
  /// Possible values are: `ENCRYPTED_ONLY`, `ALLOW_UNENCRYPTED_AND_ENCRYPTED`.
  final pulumi.Input<String?>? sslMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sslMode': ?sslMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sslMode: pulumi.decodeOptionalInput(map['sslMode'], pulumi.decodeString),
    );
  }
}
