// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_plan_member_args_doc}
/// The set of arguments for PlanMember.
/// {@endtemplate}
/// {@macro pulumi_devcenter_plan_member_args_doc}
class const PlanMemberArgs({
  /// The unique id of the member.
  final pulumi.Input<String?>? memberId,

  /// The name of a devcenter plan member.
  final pulumi.Input<String?>? memberName,

  /// The type of the member (user, group)
  final pulumi.Input<dynamic>? memberType,

  /// The name of the devcenter plan.
  required final pulumi.Input<String> planName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The tier of the member.
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'memberId': ?memberId,
      'memberName': ?memberName,
      'memberType': ?memberType,
      'planName': planName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      memberId: pulumi.decodeOptionalInput(
        map['memberId'],
        pulumi.decodeString,
      ),
      memberName: pulumi.decodeOptionalInput(
        map['memberName'],
        pulumi.decodeString,
      ),
      memberType: pulumi.decodeOptionalInput(
        map['memberType'],
        (value) => value,
      ),
      planName: pulumi.decodeInput(map['planName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
