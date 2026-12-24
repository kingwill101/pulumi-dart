// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'goldengate_connection_properties_kafka_connection_properties_bootstrap_server.dart';

class const GoldengateConnectionPropertiesKafkaConnectionProperties({
  /// Kafka bootstrap. Equivalent of bootstrap.servers configuration property
  /// in Kafka: list of KafkaBootstrapServer objects specified by host/port.
  /// Used for establishing the initial connection to the Kafka cluster.
  /// Example: "server1.example.com:9092,server2.example.com:9092"
  /// Structure is documented below.
  final pulumi.Input<
    List<
      GoldengateConnectionPropertiesKafkaConnectionPropertiesBootstrapServer
    >?
  >?
  bootstrapServers,

  /// The OCID of the Kafka cluster being referenced from OCI Streaming with
  /// Apache Kafka.
  final pulumi.Input<String?>? clusterId,

  /// The content of the consumer.properties file.
  final pulumi.Input<String?>? consumerPropertiesFile,

  /// The content of the KeyStore file.
  final pulumi.Input<String?>? keyStoreFile,

  /// Input only. The KeyStore password in plain text.
  final pulumi.Input<String?>? keyStorePassword,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the KeyStore password.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? keyStorePasswordSecretVersion,

  /// Input only. The password for Kafka basic/SASL auth in plain text.
  final pulumi.Input<String?>? password,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the password for Kafka basic/SASL auth.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? passwordSecretVersion,

  /// The content of the producer.properties file.
  final pulumi.Input<String?>? producerPropertiesFile,

  /// Security Type for Kafka.
  /// Possible values:
  /// SSL
  /// SASL_SSL
  /// PLAINTEXT
  /// SASL_PLAINTEXT
  final pulumi.Input<String?>? securityProtocol,

  /// Input only. The password for the cert inside of the KeyStore in plain text.
  final pulumi.Input<String?>? sslKeyPassword,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the password for the cert inside of the KeyStore.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? sslKeyPasswordSecretVersion,

  /// The OCID of the stream pool being referenced.
  final pulumi.Input<String?>? streamPoolId,

  /// The technology type of KafkaConnection.
  final pulumi.Input<String?>? technologyType,

  /// The content of the TrustStore file.
  final pulumi.Input<String?>? trustStoreFile,

  /// Input only. The TrustStore password in plain text.
  final pulumi.Input<String?>? trustStorePassword,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the TrustStore password.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? trustStorePasswordSecretVersion,

  /// Specifies that the user intends to authenticate to the instance using a
  /// resource principal. Applicable only for OCI Streaming connections.
  final pulumi.Input<bool?>? useResourcePrincipal,

  /// The username Oracle Goldengate uses to connect the associated system of
  /// the given technology.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootstrapServers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GoldengateConnectionPropertiesKafkaConnectionPropertiesBootstrapServer
            >,
            List<Map<String, dynamic>>
          >(
            bootstrapServers,
            (value) =>
                pulumi.Input.encodeList<
                  GoldengateConnectionPropertiesKafkaConnectionPropertiesBootstrapServer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clusterId': ?clusterId,
      'consumerPropertiesFile': ?consumerPropertiesFile,
      'keyStoreFile': ?keyStoreFile,
      'keyStorePassword': ?keyStorePassword,
      'keyStorePasswordSecretVersion': ?keyStorePasswordSecretVersion,
      'password': ?password,
      'passwordSecretVersion': ?passwordSecretVersion,
      'producerPropertiesFile': ?producerPropertiesFile,
      'securityProtocol': ?securityProtocol,
      'sslKeyPassword': ?sslKeyPassword,
      'sslKeyPasswordSecretVersion': ?sslKeyPasswordSecretVersion,
      'streamPoolId': ?streamPoolId,
      'technologyType': ?technologyType,
      'trustStoreFile': ?trustStoreFile,
      'trustStorePassword': ?trustStorePassword,
      'trustStorePasswordSecretVersion': ?trustStorePasswordSecretVersion,
      'useResourcePrincipal': ?useResourcePrincipal,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootstrapServers: pulumi.decodeOptionalInput(
        map['bootstrapServers'],
        (value) => pulumi.decodeObjectList(
          value,
          GoldengateConnectionPropertiesKafkaConnectionPropertiesBootstrapServer
              .fromMap,
        ),
      ),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      consumerPropertiesFile: pulumi.decodeOptionalInput(
        map['consumerPropertiesFile'],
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
      producerPropertiesFile: pulumi.decodeOptionalInput(
        map['producerPropertiesFile'],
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
      streamPoolId: pulumi.decodeOptionalInput(
        map['streamPoolId'],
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
      useResourcePrincipal: pulumi.decodeOptionalInput(
        map['useResourcePrincipal'],
        pulumi.decodeBool,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
