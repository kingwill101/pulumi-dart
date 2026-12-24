// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_key_response_cloudidentity_v1beta1.dart';
import 'membership_role_response_cloudidentity_v1beta1.dart';

/// Result data returned by getMembership.
class const GetMembershipCloudidentityV1beta1Result({
  /// The time when the `Membership` was created.
  final String? createTime,

  /// Delivery setting associated with the membership.
  final String? deliverySetting,

  /// Immutable. The `EntityKey` of the member. Either `member_key` or `preferred_member_key` must be set when calling MembershipsService.CreateMembership but not both; both shall be set when returned.
  final EntityKeyResponseCloudidentityV1beta1? memberKey,

  /// The [resource name](https://cloud.google.com/apis/design/resource_names) of the `Membership`. Shall be of the form `groups/{group_id}/memberships/{membership_id}`.
  final String? name,

  /// Immutable. The `EntityKey` of the member. Either `member_key` or `preferred_member_key` must be set when calling MembershipsService.CreateMembership but not both; both shall be set when returned.
  final EntityKeyResponseCloudidentityV1beta1? preferredMemberKey,

  /// The `MembershipRole`s that apply to the `Membership`. If unspecified, defaults to a single `MembershipRole` with `name` `MEMBER`. Must not contain duplicate `MembershipRole`s with the same `name`.
  final List<MembershipRoleResponseCloudidentityV1beta1>? roles,

  /// The type of the membership.
  final String? type,

  /// The time when the `Membership` was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deliverySetting': ?deliverySetting,
      'memberKey': ?memberKey?.toMap(),
      'name': ?name,
      'preferredMemberKey': ?preferredMemberKey?.toMap(),
      'roles': ?switch (roles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            MembershipRoleResponseCloudidentityV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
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
      memberKey: pulumi.decodeNullableObject(
        map['memberKey'],
        EntityKeyResponseCloudidentityV1beta1.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      preferredMemberKey: pulumi.decodeNullableObject(
        map['preferredMemberKey'],
        EntityKeyResponseCloudidentityV1beta1.fromMap,
      ),
      roles: pulumi.decodeOptional(
        map['roles'],
        (value) => pulumi.decodeObjectList(
          value,
          MembershipRoleResponseCloudidentityV1beta1.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
