// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointRedisSettings({
  /// The password provided with the auth-role and auth-token options of the AuthType setting for a Redis target endpoint.
  final pulumi.Input<String?>? authPassword,

  /// The type of authentication to perform when connecting to a Redis target. Options include `none`, `auth-token`, and `auth-role`. The `auth-token` option requires an `authPassword` value to be provided. The `auth-role` option requires `authUserName` and `authPassword` values to be provided.
  required final pulumi.Input<String> authType,

  /// The username provided with the `auth-role` option of the AuthType setting for a Redis target endpoint.
  final pulumi.Input<String?>? authUserName,

  /// TCP port for the endpoint.
  required final pulumi.Input<int> port,

  /// Fully qualified domain name of the endpoint.
  required final pulumi.Input<String> serverName,

  /// ARN for the certificate authority (CA) that DMS uses to connect to your Redis target endpoint.
  final pulumi.Input<String?>? sslCaCertificateArn,

  /// The plaintext option doesn't provide TLS encryption for traffic between endpoint and database. Options include `plaintext`, `ssl-encryption`. The default is `ssl-encryption`.
  final pulumi.Input<String?>? sslSecurityProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authPassword': ?authPassword,
      'authType': authType,
      'authUserName': ?authUserName,
      'port': port,
      'serverName': serverName,
      'sslCaCertificateArn': ?sslCaCertificateArn,
      'sslSecurityProtocol': ?sslSecurityProtocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authPassword: pulumi.decodeOptionalInput(
        map['authPassword'],
        pulumi.decodeString,
      ),
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      authUserName: pulumi.decodeOptionalInput(
        map['authUserName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      sslCaCertificateArn: pulumi.decodeOptionalInput(
        map['sslCaCertificateArn'],
        pulumi.decodeString,
      ),
      sslSecurityProtocol: pulumi.decodeOptionalInput(
        map['sslSecurityProtocol'],
        pulumi.decodeString,
      ),
    );
  }
}
