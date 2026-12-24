// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'namespace_lifecycle_state_response_gkehub_v1alpha.dart';

/// Result data returned by getNamespace.
class const GetNamespaceGkehubV1alphaResult({
  /// When the namespace was created.
  final String? createTime,

  /// When the namespace was deleted.
  final String? deleteTime,

  /// Optional. Labels for this Namespace.
  final Map<String, String>? labels,

  /// The resource name for the namespace `projects/{project}/locations/{location}/namespaces/{namespace}`
  final String? name,

  /// Optional. Namespace-level cluster namespace labels. These labels are applied to the related namespace of the member clusters bound to the parent Scope. Scope-level labels (`namespace_labels` in the Fleet Scope resource) take precedence over Namespace-level labels if they share a key. Keys and values must be Kubernetes-conformant.
  final Map<String, String>? namespaceLabels,

  /// Scope associated with the namespace
  final String? scope,

  /// State of the namespace resource.
  final NamespaceLifecycleStateResponseGkehubV1alpha? state,

  /// Google-generated UUID for this resource. This is unique across all namespace resources. If a namespace resource is deleted and another resource with the same name is created, it gets a different uid.
  final String? uid,

  /// When the namespace was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'labels': ?labels,
      'name': ?name,
      'namespaceLabels': ?namespaceLabels,
      'scope': ?scope,
      'state': ?state?.toMap(),
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namespaceLabels: pulumi.decodeOptional(
        map['namespaceLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      state: pulumi.decodeNullableObject(
        map['state'],
        NamespaceLifecycleStateResponseGkehubV1alpha.fromMap,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
