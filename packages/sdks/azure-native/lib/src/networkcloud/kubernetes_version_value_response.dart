// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// KubernetesVersionValue describes a specific Kubernetes version that can be deployed.
class const KubernetesVersionValueResponse({
  /// Additional description for the Kubernetes version.
  required final pulumi.Input<String> description,

  /// The Kubernetes version identifier.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': description, 'version': version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
