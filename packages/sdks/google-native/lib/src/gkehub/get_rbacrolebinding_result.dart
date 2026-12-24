// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rbacrole_binding_lifecycle_state_response.dart';
import 'role_response.dart';

/// Result data returned by getRbacrolebinding.
class const GetRbacrolebindingResult({
  /// When the rbacrolebinding was created.
  final String? createTime,

  /// When the rbacrolebinding was deleted.
  final String? deleteTime,

  /// group is the group, as seen by the kubernetes cluster.
  final String? group,

  /// Optional. Labels for this RBACRolebinding.
  final Map<String, String>? labels,

  /// The resource name for the rbacrolebinding `projects/{project}/locations/{location}/scopes/{scope}/rbacrolebindings/{rbacrolebinding}` or `projects/{project}/locations/{location}/memberships/{membership}/rbacrolebindings/{rbacrolebinding}`
  final String? name,

  /// Role to bind to the principal
  final RoleResponse? role,

  /// State of the rbacrolebinding resource.
  final RBACRoleBindingLifecycleStateResponse? state,

  /// Google-generated UUID for this resource. This is unique across all rbacrolebinding resources. If a rbacrolebinding resource is deleted and another resource with the same name is created, it gets a different uid.
  final String? uid,

  /// When the rbacrolebinding was last updated.
  final String? updateTime,

  /// user is the name of the user as seen by the kubernetes cluster, example "alice" or "alice@domain.tld"
  final String? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'group': ?group,
      'labels': ?labels,
      'name': ?name,
      'role': ?role?.toMap(),
      'state': ?state?.toMap(),
      'uid': ?uid,
      'updateTime': ?updateTime,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      group: pulumi.decodeOptional(map['group'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      role: pulumi.decodeNullableObject(map['role'], RoleResponse.fromMap),
      state: pulumi.decodeNullableObject(
        map['state'],
        RBACRoleBindingLifecycleStateResponse.fromMap,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      user: pulumi.decodeOptional(map['user'], pulumi.decodeString),
    );
  }
}
