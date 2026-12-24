// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesKafkaSchemaRegistryConnectionProperties({
  /// Used authentication mechanism to access Schema Registry.
  /// Possible values:
  /// NONE
  /// BASIC
  /// MUTUAL
  final pulumi.Input<String?>? authenticationType,

  /// The content of the KeyStore file.
  final pulumi.Input<String?>? keyStoreFile,

  /// Input only. The KeyStore password in plain text.
  final pulumi.Input<String?>? keyStorePassword,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the KeyStore password.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? keyStorePasswordSecretVersion,

  /// Input only. The password to access Schema Registry in plain text.
  final pulumi.Input<String?>? password,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the password to access Schema Registry using basic authentication.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? passwordSecretVersion,

  /// Input only. The password for the cert inside the KeyStore in plain text.
  final pulumi.Input<String?>? sslKeyPassword,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the password for the cert inside the KeyStore.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? sslKeyPasswordSecretVersion,

  /// The technology type of KafkaSchemaRegistryConnection.
  final pulumi.Input<String?>? technologyType,

  /// The content of the TrustStore file.
  final pulumi.Input<String?>? trustStoreFile,

  /// Input only. The TrustStore password in plain text.
  final pulumi.Input<String?>? trustStorePassword,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the TrustStore password.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? trustStorePasswordSecretVersion,

  /// Kafka Schema Registry URL.
  /// e.g.: 'https://server1.us.oracle.com:8081'
  final pulumi.Input<String?>? url,

  /// The username to access Schema Registry using basic authentication.
  /// This value is injected into
  /// 'schema.registry.basic.auth.user.info=user:password' configuration
  /// property.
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
      'sslKeyPassword': ?sslKeyPassword,
      'sslKeyPasswordSecretVersion': ?sslKeyPasswordSecretVersion,
      'technologyType': ?technologyType,
      'trustStoreFile': ?trustStoreFile,
      'trustStorePassword': ?trustStorePassword,
      'trustStorePasswordSecretVersion': ?trustStorePasswordSecretVersion,
      'url': ?url,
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
      sslKeyPassword: pulumi.decodeOptionalInput(
        map['sslKeyPassword'],
        pulumi.decodeString,
      ),
      sslKeyPasswordSecretVersion: pulumi.decodeOptionalInput(
        map['sslKeyPasswordSecretVersion'],
        pulumi.decodeString,
      ),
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
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
