// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ParentReference describes a reference to a parent object.
class const ParentReferencePatchNetworkingK8sIoV1alpha1({
  /// Group is the group of the object being referenced.
  final pulumi.Input<String?>? group,

  /// Name is the name of the object being referenced.
  final pulumi.Input<String?>? name,

  /// Namespace is the namespace of the object being referenced.
  final pulumi.Input<String?>? namespace,

  /// Resource is the resource of the object being referenced.
  final pulumi.Input<String?>? resource,

  /// UID is the uid of the object being referenced.
  final pulumi.Input<String?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'group': ?group,
      'name': ?name,
      'namespace': ?namespace,
      'resource': ?resource,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
