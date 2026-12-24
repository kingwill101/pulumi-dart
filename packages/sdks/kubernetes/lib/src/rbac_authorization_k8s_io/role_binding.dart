// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/object_meta.dart';
import 'role_ref.dart';
import 'subject.dart';

/// RoleBinding references a role, but does not contain it.  It can reference a Role in the same namespace or a ClusterRole in the global namespace. It adds who information via Subjects and namespace information by which namespace it exists in.  RoleBindings in a given namespace only have effect in that namespace.
class const RoleBinding({
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,

  /// metadata is the standard object's metadata.
  final pulumi.Input<ObjectMeta?>? metadata,

  /// roleRef can reference a Role in the current namespace or a ClusterRole in the global namespace. If the RoleRef cannot be resolved, the Authorizer must return an error. This field is immutable.
  required final pulumi.Input<RoleRef> roleRef,

  /// subjects holds references to the objects the role applies to.
  final pulumi.Input<List<Subject>?>? subjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<ObjectMeta, Map<String, dynamic>>(
            metadata,
            (value) => value.toMap(),
          ),
      'roleRef': pulumi.Input.mapInputValue<RoleRef, Map<String, dynamic>>(
        roleRef,
        (value) => value.toMap(),
      ),
      'subjects':
          ?pulumi.Input.mapOptionalInputValue<
            List<Subject>,
            List<Map<String, dynamic>>
          >(
            subjects,
            (value) => pulumi.Input.encodeList<Subject, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        ObjectMeta.fromMap,
      ),
      roleRef: pulumi.decodeObjectInput(map['roleRef'], RoleRef.fromMap),
      subjects: pulumi.decodeOptionalInput(
        map['subjects'],
        (value) => pulumi.decodeObjectList(value, Subject.fromMap),
      ),
    );
  }
}
