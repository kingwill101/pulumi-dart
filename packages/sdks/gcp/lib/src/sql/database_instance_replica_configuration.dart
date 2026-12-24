// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstanceReplicaConfiguration({
  /// PEM representation of the trusted CA's x509
  /// certificate.
  final pulumi.Input<String?>? caCertificate,

  /// Specifies if the replica is a cascadable replica. If true, instance must be in different region from primary.
  ///
  /// &gt; **NOTE:** Only supported for SQL Server database.
  final pulumi.Input<bool?>? cascadableReplica,

  /// PEM representation of the replica's x509
  /// certificate.
  final pulumi.Input<String?>? clientCertificate,

  /// PEM representation of the replica's private key. The
  /// corresponding public key in encoded in the `clientCertificate`.
  final pulumi.Input<String?>? clientKey,

  /// The number of seconds
  /// between connect retries. MySQL's default is 60 seconds.
  final pulumi.Input<int?>? connectRetryInterval,

  /// Path to a SQL file in GCS from which replica
  /// instances are created. Format is `gs://bucket/filename`. Note, if the master
  /// instance is a source representation instance this field must be present.
  final pulumi.Input<String?>? dumpFilePath,

  /// Specifies if the replica is the failover target.
  /// If the field is set to true the replica will be designated as a failover replica.
  /// If the master instance fails, the replica instance will be promoted as
  /// the new master instance.
  /// &gt; **NOTE:** Not supported for Postgres database.
  final pulumi.Input<bool?>? failoverTarget,

  /// Time in ms between replication
  /// heartbeats.
  final pulumi.Input<int?>? masterHeartbeatPeriod,

  /// Password for the replication connection.
  final pulumi.Input<String?>? password,

  /// Permissible ciphers for use in SSL encryption.
  final pulumi.Input<String?>? sslCipher,

  /// Username for replication connection.
  final pulumi.Input<String?>? username,

  /// True if the master's common name
  /// value is checked during the SSL handshake.
  final pulumi.Input<bool?>? verifyServerCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificate': ?caCertificate,
      'cascadableReplica': ?cascadableReplica,
      'clientCertificate': ?clientCertificate,
      'clientKey': ?clientKey,
      'connectRetryInterval': ?connectRetryInterval,
      'dumpFilePath': ?dumpFilePath,
      'failoverTarget': ?failoverTarget,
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
      cascadableReplica: pulumi.decodeOptionalInput(
        map['cascadableReplica'],
        pulumi.decodeBool,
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
      failoverTarget: pulumi.decodeOptionalInput(
        map['failoverTarget'],
        pulumi.decodeBool,
      ),
      masterHeartbeatPeriod: pulumi.decodeOptionalInput(
        map['masterHeartbeatPeriod'],
        pulumi.decodeInt,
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
