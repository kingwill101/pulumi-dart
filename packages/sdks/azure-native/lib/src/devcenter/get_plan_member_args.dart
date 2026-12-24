// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_get_plan_member_args_doc}
/// Arguments for getPlanMember.
/// {@endtemplate}
/// {@macro pulumi_devcenter_get_plan_member_args_doc}
class const GetPlanMemberArgs({
  /// The name of a devcenter plan member.
  required final pulumi.Input<String> memberName,

  /// The name of the devcenter plan.
  required final pulumi.Input<String> planName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'memberName': memberName,
      'planName': planName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      memberName: pulumi.decodeInput(map['memberName'], pulumi.decodeString),
      planName: pulumi.decodeInput(map['planName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
