// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterKubeAdminConfig({
  /// Base64 encoded public certificate used by clients to authenticate to the Kubernetes cluster.
  final pulumi.Input<String?>? clientCertificate,

  /// Base64 encoded private key used by clients to authenticate to the Kubernetes cluster.
  final pulumi.Input<String?>? clientKey,

  /// Base64 encoded public CA certificate used as the root of trust for the Kubernetes cluster.
  final pulumi.Input<String?>? clusterCaCertificate,

  /// The Kubernetes cluster server host.
  final pulumi.Input<String?>? host,

  /// A password or token used to authenticate to the Kubernetes cluster.
  final pulumi.Input<String?>? password,

  /// A username used to authenticate to the Kubernetes cluster.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCertificate': ?clientCertificate,
      'clientKey': ?clientKey,
      'clusterCaCertificate': ?clusterCaCertificate,
      'host': ?host,
      'password': ?password,
      'username': ?username,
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
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
