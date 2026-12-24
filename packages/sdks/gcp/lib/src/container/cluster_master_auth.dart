// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_master_auth_client_certificate_config.dart';

class const ClusterMasterAuth({
  /// Base64 encoded public certificate
  /// used by clients to authenticate to the cluster endpoint.
  final pulumi.Input<String?>? clientCertificate,

  /// Whether client certificate authorization is enabled for this cluster.  For example:
  required final pulumi.Input<ClusterMasterAuthClientCertificateConfig>
  clientCertificateConfig,

  /// Base64 encoded private key used by clients
  /// to authenticate to the cluster endpoint.
  final pulumi.Input<String?>? clientKey,

  /// Base64 encoded public certificate
  /// that is the root certificate of the cluster.
  final pulumi.Input<String?>? clusterCaCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCertificate': ?clientCertificate,
      'clientCertificateConfig':
          pulumi.Input.mapInputValue<
            ClusterMasterAuthClientCertificateConfig,
            Map<String, dynamic>
          >(clientCertificateConfig, (value) => value.toMap()),
      'clientKey': ?clientKey,
      'clusterCaCertificate': ?clusterCaCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCertificate: pulumi.decodeOptionalInput(
        map['clientCertificate'],
        pulumi.decodeString,
      ),
      clientCertificateConfig: pulumi.decodeObjectInput(
        map['clientCertificateConfig'],
        ClusterMasterAuthClientCertificateConfig.fromMap,
      ),
      clientKey: pulumi.decodeOptionalInput(
        map['clientKey'],
        pulumi.decodeString,
      ),
      clusterCaCertificate: pulumi.decodeOptionalInput(
        map['clusterCaCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
