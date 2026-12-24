// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../accesscontextmanager/condition.dart';

/// {@template pulumi_gkehub_v1alpha2_membership_iam_member_gkehub_v1alpha2_args_doc}
/// The set of arguments for MembershipIamMember.
/// {@endtemplate}
/// {@macro pulumi_gkehub_v1alpha2_membership_iam_member_gkehub_v1alpha2_args_doc}
class const MembershipIamMemberGkehubV1alpha2Args({
  /// An IAM Condition for a given binding.
  final pulumi.Input<Condition?>? condition,

  /// Identity that will be granted the privilege in role. The entry can have one of the following values:
  ///
  /// * user:{emailid}: An email address that represents a specific Google account. For example, alice@gmail.com or joe@example.com.
  /// * serviceAccount:{emailid}: An email address that represents a service account. For example, my-other-app@appspot.gserviceaccount.com.
  /// * group:{emailid}: An email address that represents a Google group. For example, admins@example.com.
  /// * domain:{domain}: A G Suite domain (primary, instead of alias) name that represents all the users of that domain. For example, google.com or example.com.
  required final pulumi.Input<String> member,

  /// The name of the resource to manage IAM policies for.
  required final pulumi.Input<String> name,

  /// The role that should be applied.
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<Condition, Map<String, dynamic>>(
            condition,
            (value) => value.toMap(),
          ),
      'member': member,
      'name': name,
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        Condition.fromMap,
      ),
      member: pulumi.decodeInput(map['member'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
