// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Read-replica configuration specific to MySQL databases.
class const MySqlReplicaConfigurationSqladminV1beta4({
  /// PEM representation of the trusted CA's x509 certificate.
  final pulumi.Input<String?>? caCertificate,

  /// PEM representation of the replica's x509 certificate.
  final pulumi.Input<String?>? clientCertificate,

  /// PEM representation of the replica's private key. The corresponsing public key is encoded in the client's certificate.
  final pulumi.Input<String?>? clientKey,

  /// Seconds to wait between connect retries. MySQL's default is 60 seconds.
  final pulumi.Input<int?>? connectRetryInterval,

  /// Path to a SQL dump file in Google Cloud Storage from which the replica instance is to be created. The URI is in the form gs://bucketName/fileName. Compressed gzip files (.gz) are also supported. Dumps have the binlog co-ordinates from which replication begins. This can be accomplished by setting --master-data to 1 when using mysqldump.
  final pulumi.Input<String?>? dumpFilePath,

  /// This is always `sql#mysqlReplicaConfiguration`.
  final pulumi.Input<String?>? kind,

  /// Interval in milliseconds between replication heartbeats.
  final pulumi.Input<String?>? masterHeartbeatPeriod,

  /// The password for the replication connection.
  final pulumi.Input<String?>? password,

  /// A list of permissible ciphers to use for SSL encryption.
  final pulumi.Input<String?>? sslCipher,

  /// The username for the replication connection.
  final pulumi.Input<String?>? username,

  /// Whether or not to check the primary instance's Common Name value in the certificate that it sends during the SSL handshake.
  final pulumi.Input<bool?>? verifyServerCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificate': ?caCertificate,
      'clientCertificate': ?clientCertificate,
      'clientKey': ?clientKey,
      'connectRetryInterval': ?connectRetryInterval,
      'dumpFilePath': ?dumpFilePath,
      'kind': ?kind,
      'masterHeartbeatPeriod': ?masterHeartbeatPeriod,
      'password': ?password,
      'sslCipher': ?sslCipher,
      'username': ?username,
      'verifyServerCertificate': ?verifyServerCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCertificate: pulumi.decodeOptionalInput(
        map['caCertificate'],
        pulumi.decodeString,
      ),
      clientCertificate: pulumi.decodeOptionalInput(
        map['clientCertificate'],
        pulumi.decodeString,
      ),
      clientKey: pulumi.decodeOptionalInput(
        map['clientKey'],
        pulumi.decodeString,
      ),
      connectRetryInterval: pulumi.decodeOptionalInput(
        map['connectRetryInterval'],
        pulumi.decodeInt,
      ),
      dumpFilePath: pulumi.decodeOptionalInput(
        map['dumpFilePath'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      masterHeartbeatPeriod: pulumi.decodeOptionalInput(
        map['masterHeartbeatPeriod'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      sslCipher: pulumi.decodeOptionalInput(
        map['sslCipher'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
      verifyServerCertificate: pulumi.decodeOptionalInput(
        map['verifyServerCertificate'],
        pulumi.decodeBool,
      ),
    );
  }
}
