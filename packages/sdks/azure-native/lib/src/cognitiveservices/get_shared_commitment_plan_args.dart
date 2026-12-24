// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognitiveservices_get_shared_commitment_plan_args_doc}
/// Arguments for getSharedCommitmentPlan.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_get_shared_commitment_plan_args_doc}
class const GetSharedCommitmentPlanArgs({
  /// The name of the commitmentPlan associated with the Cognitive Services Account
  required final pulumi.Input<String> commitmentPlanName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitmentPlanName': commitmentPlanName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitmentPlanName: pulumi.decodeInput(
        map['commitmentPlanName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
