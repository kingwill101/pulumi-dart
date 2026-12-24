// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesJavaMessageServiceConnectionProperties({
  /// Authentication type for Java Message Service.
  /// Possible values:
  /// NONE
  /// BASIC
  final pulumi.Input<String?>? authenticationType,

  /// The Java class implementing javax.jms.ConnectionFactory interface supplied
  /// by the JMS provider.
  final pulumi.Input<String?>? connectionFactory,

  /// Connection URL of the Java Message Service, specifying the protocol, host,
  /// and port. e.g.: 'mq://myjms.host.domain:7676'
  final pulumi.Input<String?>? connectionUrl,

  /// The Connection Factory can be looked up using this name.
  /// e.g.: 'ConnectionFactory'
  final pulumi.Input<String?>? jndiConnectionFactory,

  /// The implementation of javax.naming.spi.InitialContextFactory interface
  /// used to obtain initial naming context.
  final pulumi.Input<String?>? jndiInitialContextFactory,

  /// The URL that Java Message Service will use to contact the JNDI provider.
  /// e.g.: 'tcp://myjms.host.domain:61616?jms.prefetchPolicy.all=1000'
  final pulumi.Input<String?>? jndiProviderUrl,

  /// The password associated to the principal.
  final pulumi.Input<String?>? jndiSecurityCredentialsSecret,

  /// Specifies the identity of the principal (user) to be authenticated.
  final pulumi.Input<String?>? jndiSecurityPrincipal,

  /// The content of the KeyStore file.
  final pulumi.Input<String?>? keyStoreFile,

  /// Input only. The KeyStore password in plain text.
  final pulumi.Input<String?>? keyStorePassword,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the KeyStore password.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? keyStorePasswordSecretVersion,

  /// Input only. The password Oracle Goldengate uses to connect the Java Message Service
  /// in plain text.
  final pulumi.Input<String?>? password,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the password Oracle Goldengate uses to connect the associated Java
  /// Message Service.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? passwordSecretVersion,

  /// Security protocol for Java Message Service.
  /// Possible values:
  /// PLAIN
  /// TLS
  /// MTLS
  final pulumi.Input<String?>? securityProtocol,

  /// Input only. The password for the cert inside of the KeyStore in plain text.
  final pulumi.Input<String?>? sslKeyPassword,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the password for the cert inside of the KeyStore.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? sslKeyPasswordSecretVersion,

  /// The technology type of JavaMessageServiceConnection.
  final pulumi.Input<String?>? technologyType,

  /// The content of the TrustStore file.
  final pulumi.Input<String?>? trustStoreFile,

  /// Input only. The TrustStore password in plain text.
  final pulumi.Input<String?>? trustStorePassword,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the TrustStore password.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? trustStorePasswordSecretVersion,

  /// If set to true, Java Naming and Directory Interface (JNDI) properties
  /// should be provided.
  final pulumi.Input<bool?>? useJndi,

  /// The username Oracle Goldengate uses to connect to the Java Message
  /// Service.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': ?authenticationType,
      'connectionFactory': ?connectionFactory,
      'connectionUrl': ?connectionUrl,
      'jndiConnectionFactory': ?jndiConnectionFactory,
      'jndiInitialContextFactory': ?jndiInitialContextFactory,
      'jndiProviderUrl': ?jndiProviderUrl,
      'jndiSecurityCredentialsSecret': ?jndiSecurityCredentialsSecret,
      'jndiSecurityPrincipal': ?jndiSecurityPrincipal,
      'keyStoreFile': ?keyStoreFile,
      'keyStorePassword': ?keyStorePassword,
      'keyStorePasswordSecretVersion': ?keyStorePasswordSecretVersion,
      'password': ?password,
      'passwordSecretVersion': ?passwordSecretVersion,
      'securityProtocol': ?securityProtocol,
      'sslKeyPassword': ?sslKeyPassword,
      'sslKeyPasswordSecretVersion': ?sslKeyPasswordSecretVersion,
      'technologyType': ?technologyType,
      'trustStoreFile': ?trustStoreFile,
      'trustStorePassword': ?trustStorePassword,
      'trustStorePasswordSecretVersion': ?trustStorePasswordSecretVersion,
      'useJndi': ?useJndi,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      connectionFactory: pulumi.decodeOptionalInput(
        map['connectionFactory'],
        pulumi.decodeString,
      ),
      connectionUrl: pulumi.decodeOptionalInput(
        map['connectionUrl'],
        pulumi.decodeString,
      ),
      jndiConnectionFactory: pulumi.decodeOptionalInput(
        map['jndiConnectionFactory'],
        pulumi.decodeString,
      ),
      jndiInitialContextFactory: pulumi.decodeOptionalInput(
        map['jndiInitialContextFactory'],
        pulumi.decodeString,
      ),
      jndiProviderUrl: pulumi.decodeOptionalInput(
        map['jndiProviderUrl'],
        pulumi.decodeString,
      ),
      jndiSecurityCredentialsSecret: pulumi.decodeOptionalInput(
        map['jndiSecurityCredentialsSecret'],
        pulumi.decodeString,
      ),
      jndiSecurityPrincipal: pulumi.decodeOptionalInput(
        map['jndiSecurityPrincipal'],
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
      securityProtocol: pulumi.decodeOptionalInput(
        map['securityProtocol'],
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
      useJndi: pulumi.decodeOptionalInput(map['useJndi'], pulumi.decodeBool),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
