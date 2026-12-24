// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_reference_response_sqladmin_v1beta4.dart';

/// On-premises instance configuration.
class const OnPremisesConfigurationResponseSqladminV1beta4({
  /// PEM representation of the trusted CA's x509 certificate.
  required final pulumi.Input<String> caCertificate,

  /// PEM representation of the replica's x509 certificate.
  required final pulumi.Input<String> clientCertificate,

  /// PEM representation of the replica's private key. The corresponsing public key is encoded in the client's certificate.
  required final pulumi.Input<String> clientKey,

  /// The dump file to create the Cloud SQL replica.
  required final pulumi.Input<String> dumpFilePath,

  /// The host and port of the on-premises instance in host:port format
  required final pulumi.Input<String> hostPort,

  /// This is always `sql#onPremisesConfiguration`.
  required final pulumi.Input<String> kind,

  /// The password for connecting to on-premises instance.
  required final pulumi.Input<String> password,

  /// The reference to Cloud SQL instance if the source is Cloud SQL.
  required final pulumi.Input<InstanceReferenceResponseSqladminV1beta4>
  sourceInstance,

  /// The username for connecting to on-premises instance.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificate': caCertificate,
      'clientCertificate': clientCertificate,
      'clientKey': clientKey,
      'dumpFilePath': dumpFilePath,
      'hostPort': hostPort,
      'kind': kind,
      'password': password,
      'sourceInstance':
          pulumi.Input.mapInputValue<
            InstanceReferenceResponseSqladminV1beta4,
            Map<String, dynamic>
          >(sourceInstance, (value) => value.toMap()),
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCertificate: pulumi.decodeInput(
        map['caCertificate'],
        pulumi.decodeString,
      ),
      clientCertificate: pulumi.decodeInput(
        map['clientCertificate'],
        pulumi.decodeString,
      ),
      clientKey: pulumi.decodeInput(map['clientKey'], pulumi.decodeString),
      dumpFilePath: pulumi.decodeInput(
        map['dumpFilePath'],
        pulumi.decodeString,
      ),
      hostPort: pulumi.decodeInput(map['hostPort'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      sourceInstance: pulumi.decodeObjectInput(
        map['sourceInstance'],
        InstanceReferenceResponseSqladminV1beta4.fromMap,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
