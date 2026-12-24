// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProxyAuth({
  /// Type of authentication that the proxy uses for connections from the proxy to the underlying database. One of `SECRETS`.
  final pulumi.Input<String?>? authScheme,

  /// Type of authentication the proxy uses for connections from clients. Valid values are `MYSQL_CACHING_SHA2_PASSWORD`, `MYSQL_NATIVE_PASSWORD`, `POSTGRES_SCRAM_SHA_256`, `POSTGRES_MD5`, and `SQL_SERVER_AUTHENTICATION`.
  final pulumi.Input<String?>? clientPasswordAuthType,

  /// User-specified description about the authentication used by a proxy to log in as a specific database user.
  final pulumi.Input<String?>? description,

  /// Whether to require or disallow AWS Identity and Access Management (IAM) authentication for connections to the proxy. One of `DISABLED`, `REQUIRED`.
  final pulumi.Input<String?>? iamAuth,

  /// ARN representing the secret that the proxy uses to authenticate to the RDS DB instance or Aurora DB cluster. These secrets are stored within Amazon Secrets Manager.
  final pulumi.Input<String?>? secretArn,

  /// Name of the database user to which the proxy connects.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authScheme': ?authScheme,
      'clientPasswordAuthType': ?clientPasswordAuthType,
      'description': ?description,
      'iamAuth': ?iamAuth,
      'secretArn': ?secretArn,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authScheme: pulumi.decodeOptionalInput(
        map['authScheme'],
        pulumi.decodeString,
      ),
      clientPasswordAuthType: pulumi.decodeOptionalInput(
        map['clientPasswordAuthType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      iamAuth: pulumi.decodeOptionalInput(map['iamAuth'], pulumi.decodeString),
      secretArn: pulumi.decodeOptionalInput(
        map['secretArn'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
