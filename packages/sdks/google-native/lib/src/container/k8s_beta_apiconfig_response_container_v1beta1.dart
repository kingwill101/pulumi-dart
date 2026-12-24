// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Kubernetes open source beta apis enabled on the cluster.
class const K8sBetaAPIConfigResponseContainerV1beta1({
  /// api name, e.g. storage.k8s.io/v1beta1/csistoragecapacities.
  required final pulumi.Input<List<String>> enabledApis,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabledApis': enabledApis};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledApis: pulumi.decodeInput(
        map['enabledApis'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
