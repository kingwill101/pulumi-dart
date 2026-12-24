// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetProxyAuth({
  /// Type of authentication that the proxy uses for connections from the proxy to the underlying database.
  required final pulumi.Input<String> authScheme,

  /// Type of authentication the proxy uses for connections from clients.
  required final pulumi.Input<String> clientPasswordAuthType,

  /// User-specified description about the authentication used by a proxy to log in as a specific database user.
  required final pulumi.Input<String> description,

  /// Whether to require or disallow AWS Identity and Access Management (IAM) authentication for connections to the proxy.
  required final pulumi.Input<String> iamAuth,

  /// ARN representing the secret that the proxy uses to authenticate to the RDS DB instance or Aurora DB cluster.
  required final pulumi.Input<String> secretArn,

  /// Name of the database user to which the proxy connects.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authScheme': authScheme,
      'clientPasswordAuthType': clientPasswordAuthType,
      'description': description,
      'iamAuth': iamAuth,
      'secretArn': secretArn,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authScheme: pulumi.decodeInput(map['authScheme'], pulumi.decodeString),
      clientPasswordAuthType: pulumi.decodeInput(
        map['clientPasswordAuthType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      iamAuth: pulumi.decodeInput(map['iamAuth'], pulumi.decodeString),
      secretArn: pulumi.decodeInput(map['secretArn'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
