// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterKubeConfig({
  /// The PEM-encoded public certificate used by clients to access the cluster. Only available if token authentication is not supported on your cluster.
  final pulumi.Input<String?>? clientCertificate,

  /// The PEM-encoded private key used by clients to access the cluster. Only available if token authentication is not supported on your cluster.
  final pulumi.Input<String?>? clientKey,

  /// The base64 encoded public certificate for the cluster's certificate authority.
  final pulumi.Input<String?>? clusterCaCertificate,

  /// The date and time when the credentials will expire and need to be regenerated.
  final pulumi.Input<String?>? expiresAt,

  /// The URL of the API server on the Kubernetes master node.
  final pulumi.Input<String?>? host,

  /// The full contents of the Kubernetes cluster's kubeconfig file.
  final pulumi.Input<String?>? rawConfig,

  /// The DigitalOcean API access token used by clients to access the cluster.
  final pulumi.Input<String?>? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCertificate': ?clientCertificate,
      'clientKey': ?clientKey,
      'clusterCaCertificate': ?clusterCaCertificate,
      'expiresAt': ?expiresAt,
      'host': ?host,
      'rawConfig': ?rawConfig,
      'token': ?token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCertificate: pulumi.decodeOptionalInput(
        map['clientCertificate'],
        pulumi.decodeString,
      ),
      clientKey: pulumi.decodeOptionalInput(
        map['clientKey'],
        pulumi.decodeString,
      ),
      clusterCaCertificate: pulumi.decodeOptionalInput(
        map['clusterCaCertificate'],
        pulumi.decodeString,
      ),
      expiresAt: pulumi.decodeOptionalInput(
        map['expiresAt'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      rawConfig: pulumi.decodeOptionalInput(
        map['rawConfig'],
        pulumi.decodeString,
      ),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
    );
  }
}
