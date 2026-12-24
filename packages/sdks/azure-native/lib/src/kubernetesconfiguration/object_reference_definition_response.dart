// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Object reference to a Kubernetes object on a cluster
class const ObjectReferenceDefinitionResponse({
  /// Name of the object
  final pulumi.Input<String?>? name,

  /// Namespace of the object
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
