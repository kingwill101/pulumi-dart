// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A reference to a namespaced resource in Kubernetes.
class const NamespacedName({
  /// Optional. The name of the Kubernetes resource.
  final pulumi.Input<String?>? name,

  /// Optional. The Namespace of the Kubernetes resource.
  final pulumi.Input<String?>? namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'namespace': ?namespace};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
    );
  }
}
