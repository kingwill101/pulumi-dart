// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesRedisConnectionProperties({
  /// Authentication type for Redis.
  /// Possible values:
  /// NONE
  /// BASIC
  final pulumi.Input<String?>? authenticationType,

  /// The content of the KeyStore file.
  final pulumi.Input<String?>? keyStoreFile,

  /// Input only. The KeyStore password in plain text.
  final pulumi.Input<String?>? keyStorePassword,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the KeyStore password.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? keyStorePasswordSecretVersion,

  /// Input only. The password Oracle Goldengate uses for Redis connection in plain text.
  final pulumi.Input<String?>? password,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the password Oracle Goldengate uses for Redis connection.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? passwordSecretVersion,

  /// The OCID of the Redis cluster.
  final pulumi.Input<String?>? redisClusterId,

  /// Security protocol for Redis.
  /// Possible values:
  /// PLAIN
  /// TLS
  /// MTLS
  final pulumi.Input<String?>? securityProtocol,

  /// Comma separated list of Redis server addresses, specified as host:port
  /// entries, where :port is optional. If port is not specified, it defaults
  /// to 6379. Example: "server1.example.com:6379,server2.example.com:6379"
  final pulumi.Input<String?>? servers,

  /// The technology type of RedisConnection.
  final pulumi.Input<String?>? technologyType,

  /// The content of the TrustStore file.
  final pulumi.Input<String?>? trustStoreFile,

  /// Input only. The TrustStore password in plain text.
  final pulumi.Input<String?>? trustStorePassword,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the TrustStore password.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? trustStorePasswordSecretVersion,

  /// The username Oracle Goldengate uses to connect the associated system of
  /// the given technology.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': ?authenticationType,
      'keyStoreFile': ?keyStoreFile,
      'keyStorePassword': ?keyStorePassword,
      'keyStorePasswordSecretVersion': ?keyStorePasswordSecretVersion,
      'password': ?password,
      'passwordSecretVersion': ?passwordSecretVersion,
      'redisClusterId': ?redisClusterId,
      'securityProtocol': ?securityProtocol,
      'servers': ?servers,
      'technologyType': ?technologyType,
      'trustStoreFile': ?trustStoreFile,
      'trustStorePassword': ?trustStorePassword,
      'trustStorePasswordSecretVersion': ?trustStorePasswordSecretVersion,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      keyStoreFile: pulumi.decodeOptionalInput(
        map['keyStoreFile'],
        pulumi.decodeString,
      ),
      keyStorePassword: pulumi.decodeOptionalInput(
        map['keyStorePassword'],
        pulumi.decodeString,
      ),
      keyStorePasswordSecretVersion: pulumi.decodeOptionalInput(
        map['keyStorePasswordSecretVersion'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordSecretVersion: pulumi.decodeOptionalInput(
        map['passwordSecretVersion'],
        pulumi.decodeString,
      ),
      redisClusterId: pulumi.decodeOptionalInput(
        map['redisClusterId'],
        pulumi.decodeString,
      ),
      securityProtocol: pulumi.decodeOptionalInput(
        map['securityProtocol'],
        pulumi.decodeString,
      ),
      servers: pulumi.decodeOptionalInput(map['servers'], pulumi.decodeString),
      technologyType: pulumi.decodeOptionalInput(
        map['technologyType'],
        pulumi.decodeString,
      ),
      trustStoreFile: pulumi.decodeOptionalInput(
        map['trustStoreFile'],
        pulumi.decodeString,
      ),
      trustStorePassword: pulumi.decodeOptionalInput(
        map['trustStorePassword'],
        pulumi.decodeString,
      ),
      trustStorePasswordSecretVersion: pulumi.decodeOptionalInput(
        map['trustStorePasswordSecretVersion'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
