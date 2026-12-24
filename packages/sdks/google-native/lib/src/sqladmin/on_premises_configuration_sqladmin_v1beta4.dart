// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_reference_sqladmin_v1beta4.dart';

/// On-premises instance configuration.
class const OnPremisesConfigurationSqladminV1beta4({
  /// PEM representation of the trusted CA's x509 certificate.
  final pulumi.Input<String?>? caCertificate,

  /// PEM representation of the replica's x509 certificate.
  final pulumi.Input<String?>? clientCertificate,

  /// PEM representation of the replica's private key. The corresponsing public key is encoded in the client's certificate.
  final pulumi.Input<String?>? clientKey,

  /// The dump file to create the Cloud SQL replica.
  final pulumi.Input<String?>? dumpFilePath,

  /// The host and port of the on-premises instance in host:port format
  final pulumi.Input<String?>? hostPort,

  /// This is always `sql#onPremisesConfiguration`.
  final pulumi.Input<String?>? kind,

  /// The password for connecting to on-premises instance.
  final pulumi.Input<String?>? password,

  /// The reference to Cloud SQL instance if the source is Cloud SQL.
  final pulumi.Input<InstanceReferenceSqladminV1beta4?>? sourceInstance,

  /// The username for connecting to on-premises instance.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificate': ?caCertificate,
      'clientCertificate': ?clientCertificate,
      'clientKey': ?clientKey,
      'dumpFilePath': ?dumpFilePath,
      'hostPort': ?hostPort,
      'kind': ?kind,
      'password': ?password,
      'sourceInstance':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceReferenceSqladminV1beta4,
            Map<String, dynamic>
          >(sourceInstance, (value) => value.toMap()),
      'username': ?username,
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
      dumpFilePath: pulumi.decodeOptionalInput(
        map['dumpFilePath'],
        pulumi.decodeString,
      ),
      hostPort: pulumi.decodeOptionalInput(
        map['hostPort'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      sourceInstance: pulumi.decodeOptionalObjectInput(
        map['sourceInstance'],
        InstanceReferenceSqladminV1beta4.fromMap,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
