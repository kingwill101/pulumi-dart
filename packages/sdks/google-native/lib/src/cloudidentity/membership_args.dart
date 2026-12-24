// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_key.dart';
import 'membership_role.dart';

/// {@template pulumi_cloudidentity_v1_membership_args_doc}
/// The set of arguments for Membership.
/// {@endtemplate}
/// {@macro pulumi_cloudidentity_v1_membership_args_doc}
class const MembershipArgs({
  required final pulumi.Input<String> groupId,

  /// Immutable. The `EntityKey` of the member.
  required final pulumi.Input<EntityKey> preferredMemberKey,

  /// The `MembershipRole`s that apply to the `Membership`. If unspecified, defaults to a single `MembershipRole` with `name` `MEMBER`. Must not contain duplicate `MembershipRole`s with the same `name`.
  final pulumi.Input<List<MembershipRole>?>? roles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupId': groupId,
      'preferredMemberKey':
          pulumi.Input.mapInputValue<EntityKey, Map<String, dynamic>>(
            preferredMemberKey,
            (value) => value.toMap(),
          ),
      'roles':
          ?pulumi.Input.mapOptionalInputValue<
            List<MembershipRole>,
            List<Map<String, dynamic>>
          >(
            roles,
            (value) =>
                pulumi.Input.encodeList<MembershipRole, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      preferredMemberKey: pulumi.decodeObjectInput(
        map['preferredMemberKey'],
        EntityKey.fromMap,
      ),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeObjectList(value, MembershipRole.fromMap),
      ),
    );
  }
}
