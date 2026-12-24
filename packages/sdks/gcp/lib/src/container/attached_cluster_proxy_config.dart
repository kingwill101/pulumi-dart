// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attached_cluster_proxy_config_kubernetes_secret.dart';

class const AttachedClusterProxyConfig({
  /// The Kubernetes Secret resource that contains the HTTP(S) proxy configuration.
  /// Structure is documented below.
  final pulumi.Input<AttachedClusterProxyConfigKubernetesSecret?>?
  kubernetesSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetesSecret':
          ?pulumi.Input.mapOptionalInputValue<
            AttachedClusterProxyConfigKubernetesSecret,
            Map<String, dynamic>
          >(kubernetesSecret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetesSecret: pulumi.decodeOptionalObjectInput(
        map['kubernetesSecret'],
        AttachedClusterProxyConfigKubernetesSecret.fromMap,
      ),
    );
  }
}
