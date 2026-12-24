// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseInstancesInstanceReplicaConfiguration({
  /// PEM representation of the trusted CA's x509 certificate.
  required final pulumi.Input<String> caCertificate,

  /// Specifies if a SQL Server replica is a cascadable replica. A cascadable replica is a SQL Server cross region replica that supports replica(s) under it.
  required final pulumi.Input<bool> cascadableReplica,

  /// PEM representation of the replica's x509 certificate.
  required final pulumi.Input<String> clientCertificate,

  /// PEM representation of the replica's private key. The corresponding public key in encoded in the client_certificate.
  required final pulumi.Input<String> clientKey,

  /// The number of seconds between connect retries. MySQL's default is 60 seconds.
  required final pulumi.Input<int> connectRetryInterval,

  /// Path to a SQL file in Google Cloud Storage from which replica instances are created. Format is gs://bucket/filename.
  required final pulumi.Input<String> dumpFilePath,

  /// Specifies if the replica is the failover target. If the field is set to true the replica will be designated as a failover replica. If the master instance fails, the replica instance will be promoted as the new master instance. Not supported for Postgres
  required final pulumi.Input<bool> failoverTarget,

  /// Time in ms between replication heartbeats.
  required final pulumi.Input<int> masterHeartbeatPeriod,

  /// Password for the replication connection.
  required final pulumi.Input<String> password,

  /// Permissible ciphers for use in SSL encryption.
  required final pulumi.Input<String> sslCipher,

  /// Username for replication connection.
  required final pulumi.Input<String> username,

  /// True if the master's common name value is checked during the SSL handshake.
  required final pulumi.Input<bool> verifyServerCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificate': caCertificate,
      'cascadableReplica': cascadableReplica,
      'clientCertificate': clientCertificate,
      'clientKey': clientKey,
      'connectRetryInterval': connectRetryInterval,
      'dumpFilePath': dumpFilePath,
      'failoverTarget': failoverTarget,
      'masterHeartbeatPeriod': masterHeartbeatPeriod,
      'password': password,
      'sslCipher': sslCipher,
      'username': username,
      'verifyServerCertificate': verifyServerCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCertificate: pulumi.decodeInput(
        map['caCertificate'],
        pulumi.decodeString,
      ),
      cascadableReplica: pulumi.decodeInput(
        map['cascadableReplica'],
        pulumi.decodeBool,
      ),
      clientCertificate: pulumi.decodeInput(
        map['clientCertificate'],
        pulumi.decodeString,
      ),
      clientKey: pulumi.decodeInput(map['clientKey'], pulumi.decodeString),
      connectRetryInterval: pulumi.decodeInput(
        map['connectRetryInterval'],
        pulumi.decodeInt,
      ),
      dumpFilePath: pulumi.decodeInput(
        map['dumpFilePath'],
        pulumi.decodeString,
      ),
      failoverTarget: pulumi.decodeInput(
        map['failoverTarget'],
        pulumi.decodeBool,
      ),
      masterHeartbeatPeriod: pulumi.decodeInput(
        map['masterHeartbeatPeriod'],
        pulumi.decodeInt,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      sslCipher: pulumi.decodeInput(map['sslCipher'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
      verifyServerCertificate: pulumi.decodeInput(
        map['verifyServerCertificate'],
        pulumi.decodeBool,
      ),
    );
  }
}
