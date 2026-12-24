// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ParentReference describes a reference to a parent object.
class const ParentReferenceNetworkingK8sIoV1beta1({
  /// Group is the group of the object being referenced.
  final pulumi.Input<String?>? group,

  /// Name is the name of the object being referenced.
  required final pulumi.Input<String> name,

  /// Namespace is the namespace of the object being referenced.
  final pulumi.Input<String?>? namespace,

  /// Resource is the resource of the object being referenced.
  required final pulumi.Input<String> resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'group': ?group,
      'name': name,
      'namespace': ?namespace,
      'resource': resource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      resource: pulumi.decodeInput(map['resource'], pulumi.decodeString),
    );
  }
}
