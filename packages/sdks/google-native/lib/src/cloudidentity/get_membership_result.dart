// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_key_response.dart';
import 'membership_role_response.dart';

/// Result data returned by getMembership.
class const GetMembershipResult({
  /// The time when the `Membership` was created.
  final String? createTime,

  /// Delivery setting associated with the membership.
  final String? deliverySetting,

  /// The [resource name](https://cloud.google.com/apis/design/resource_names) of the `Membership`. Shall be of the form `groups/{group}/memberships/{membership}`.
  final String? name,

  /// Immutable. The `EntityKey` of the member.
  final EntityKeyResponse? preferredMemberKey,

  /// The `MembershipRole`s that apply to the `Membership`. If unspecified, defaults to a single `MembershipRole` with `name` `MEMBER`. Must not contain duplicate `MembershipRole`s with the same `name`.
  final List<MembershipRoleResponse>? roles,

  /// The type of the membership.
  final String? type,

  /// The time when the `Membership` was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deliverySetting': ?deliverySetting,
      'name': ?name,
      'preferredMemberKey': ?preferredMemberKey?.toMap(),
      'roles': ?switch (roles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<MembershipRoleResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deliverySetting: pulumi.decodeOptional(
        map['deliverySetting'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      preferredMemberKey: pulumi.decodeNullableObject(
        map['preferredMemberKey'],
        EntityKeyResponse.fromMap,
      ),
      roles: pulumi.decodeOptional(
        map['roles'],
        (value) =>
            pulumi.decodeObjectList(value, MembershipRoleResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
