// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKubernetesClusterKubeConfig({
  /// The PEM-encoded public certificate used by clients to access the cluster. Only available if token authentication is not supported on your cluster.
  required final pulumi.Input<String> clientCertificate,

  /// The PEM-encoded private key used by clients to access the cluster. Only available if token authentication is not supported on your cluster.
  required final pulumi.Input<String> clientKey,

  /// The base64 encoded public certificate for the cluster's certificate authority.
  required final pulumi.Input<String> clusterCaCertificate,

  /// The date and time when the credentials will expire and need to be regenerated.
  required final pulumi.Input<String> expiresAt,

  /// The URL of the API server on the Kubernetes master node.
  required final pulumi.Input<String> host,

  /// The full contents of the Kubernetes cluster's kubeconfig file.
  required final pulumi.Input<String> rawConfig,

  /// The DigitalOcean API access token used by clients to access the cluster.
  required final pulumi.Input<String> token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCertificate': clientCertificate,
      'clientKey': clientKey,
      'clusterCaCertificate': clusterCaCertificate,
      'expiresAt': expiresAt,
      'host': host,
      'rawConfig': rawConfig,
      'token': token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCertificate: pulumi.decodeInput(
        map['clientCertificate'],
        pulumi.decodeString,
      ),
      clientKey: pulumi.decodeInput(map['clientKey'], pulumi.decodeString),
      clusterCaCertificate: pulumi.decodeInput(
        map['clusterCaCertificate'],
        pulumi.decodeString,
      ),
      expiresAt: pulumi.decodeInput(map['expiresAt'], pulumi.decodeString),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      rawConfig: pulumi.decodeInput(map['rawConfig'], pulumi.decodeString),
      token: pulumi.decodeInput(map['token'], pulumi.decodeString),
    );
  }
}
