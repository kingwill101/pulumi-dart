// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKubernetesClusterKubeAdminConfig({
  /// Base64 encoded public certificate used by clients to authenticate to the Kubernetes cluster.
  required final pulumi.Input<String> clientCertificate,

  /// Base64 encoded private key used by clients to authenticate to the Kubernetes cluster.
  required final pulumi.Input<String> clientKey,

  /// Base64 encoded public CA certificate used as the root of trust for the Kubernetes cluster.
  required final pulumi.Input<String> clusterCaCertificate,

  /// The Kubernetes cluster server host.
  required final pulumi.Input<String> host,

  /// A password or token used to authenticate to the Kubernetes cluster.
  required final pulumi.Input<String> password,

  /// A username used to authenticate to the Kubernetes cluster.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCertificate': clientCertificate,
      'clientKey': clientKey,
      'clusterCaCertificate': clusterCaCertificate,
      'host': host,
      'password': password,
      'username': username,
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
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
