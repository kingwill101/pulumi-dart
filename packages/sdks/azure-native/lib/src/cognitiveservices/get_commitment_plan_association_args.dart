// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognitiveservices_get_commitment_plan_association_args_doc}
/// Arguments for getCommitmentPlanAssociation.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_get_commitment_plan_association_args_doc}
class const GetCommitmentPlanAssociationArgs({
  /// The name of the commitment plan association with the Cognitive Services Account
  required final pulumi.Input<String> commitmentPlanAssociationName,

  /// The name of the commitmentPlan associated with the Cognitive Services Account
  required final pulumi.Input<String> commitmentPlanName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitmentPlanAssociationName': commitmentPlanAssociationName,
      'commitmentPlanName': commitmentPlanName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitmentPlanAssociationName: pulumi.decodeInput(
        map['commitmentPlanAssociationName'],
        pulumi.decodeString,
      ),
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
