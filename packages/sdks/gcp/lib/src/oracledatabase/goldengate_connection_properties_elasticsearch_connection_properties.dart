// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesElasticsearchConnectionProperties({
  /// Authentication type for Elasticsearch.
  /// Possible values:
  /// NONE
  /// BASIC
  final pulumi.Input<String?>? authenticationType,

  /// Fingerprint required by TLS security protocol.
  /// Eg.: '6152b2dfbff200f973c5074a5b91d06ab3b472c07c09a1ea57bb7fd406cdce9c'
  final pulumi.Input<String?>? fingerprint,

  /// Input only. The password Oracle Goldengate uses for Elastic Search connection
  /// in plain text.
  final pulumi.Input<String?>? password,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the password Oracle Goldengate uses for Elastic Search connection.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? passwordSecretVersion,

  /// Security protocol for Elasticsearch.
  /// Possible values:
  /// PLAIN
  /// TLS
  final pulumi.Input<String?>? securityProtocol,

  /// Comma separated list of Elasticsearch server addresses, specified as
  /// host:port entries, where :port is optional. If port is not specified, it
  /// defaults to 9200. Example:
  /// "server1.example.com:4000,server2.example.com:4000"
  final pulumi.Input<String?>? servers,

  /// The technology type of ElasticsearchConnection.
  final pulumi.Input<String?>? technologyType,

  /// The username Oracle Goldengate uses to connect the associated system of
  /// the given technology.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': ?authenticationType,
      'fingerprint': ?fingerprint,
      'password': ?password,
      'passwordSecretVersion': ?passwordSecretVersion,
      'securityProtocol': ?securityProtocol,
      'servers': ?servers,
      'technologyType': ?technologyType,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      fingerprint: pulumi.decodeOptionalInput(
        map['fingerprint'],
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
      servers: pulumi.decodeOptionalInput(map['servers'], pulumi.decodeString),
      technologyType: pulumi.decodeOptionalInput(
        map['technologyType'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
