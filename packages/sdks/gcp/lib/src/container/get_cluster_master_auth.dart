// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_master_auth_client_certificate_config.dart';

class const GetClusterMasterAuth({
  /// Base64 encoded public certificate used by clients to authenticate to the cluster endpoint.
  required final pulumi.Input<String> clientCertificate,

  /// Whether client certificate authorization is enabled for this cluster.
  required final pulumi.Input<List<GetClusterMasterAuthClientCertificateConfig>>
  clientCertificateConfigs,

  /// Base64 encoded private key used by clients to authenticate to the cluster endpoint.
  required final pulumi.Input<String> clientKey,

  /// Base64 encoded public certificate that is the root of trust for the cluster.
  required final pulumi.Input<String> clusterCaCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCertificate': clientCertificate,
      'clientCertificateConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterMasterAuthClientCertificateConfig>,
            List<Map<String, dynamic>>
          >(
            clientCertificateConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterMasterAuthClientCertificateConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientKey': clientKey,
      'clusterCaCertificate': clusterCaCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCertificate: pulumi.decodeInput(
        map['clientCertificate'],
        pulumi.decodeString,
      ),
      clientCertificateConfigs: pulumi.decodeInput(
        map['clientCertificateConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMasterAuthClientCertificateConfig.fromMap,
        ),
      ),
      clientKey: pulumi.decodeInput(map['clientKey'], pulumi.decodeString),
      clusterCaCertificate: pulumi.decodeInput(
        map['clusterCaCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
