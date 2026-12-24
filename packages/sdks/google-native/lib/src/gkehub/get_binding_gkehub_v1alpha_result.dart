// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'membership_binding_lifecycle_state_response_gkehub_v1alpha.dart';

/// Result data returned by getBinding.
class const GetBindingGkehubV1alphaResult({
  /// When the membership binding was created.
  final String? createTime,

  /// When the membership binding was deleted.
  final String? deleteTime,

  /// Optional. Labels for this MembershipBinding.
  final Map<String, String>? labels,

  /// The resource name for the membershipbinding itself `projects/{project}/locations/{location}/memberships/{membership}/bindings/{membershipbinding}`
  final String? name,

  /// A Scope resource name in the format `projects/*/locations/*/scopes/*`.
  final String? scope,

  /// State of the membership binding resource.
  final MembershipBindingLifecycleStateResponseGkehubV1alpha? state,

  /// Google-generated UUID for this resource. This is unique across all membershipbinding resources. If a membershipbinding resource is deleted and another resource with the same name is created, it gets a different uid.
  final String? uid,

  /// When the membership binding was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'labels': ?labels,
      'name': ?name,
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
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      state: pulumi.decodeNullableObject(
        map['state'],
        MembershipBindingLifecycleStateResponseGkehubV1alpha.fromMap,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
