// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognitiveservices_commitment_plan_association_args_doc}
/// The set of arguments for CommitmentPlanAssociation.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_commitment_plan_association_args_doc}
class const CommitmentPlanAssociationArgs({
  /// The Azure resource id of the account.
  final pulumi.Input<String?>? accountId,

  /// The name of the commitment plan association with the Cognitive Services Account
  final pulumi.Input<String?>? commitmentPlanAssociationName,

  /// The name of the commitmentPlan associated with the Cognitive Services Account
  required final pulumi.Input<String> commitmentPlanName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'commitmentPlanAssociationName': ?commitmentPlanAssociationName,
      'commitmentPlanName': commitmentPlanName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      commitmentPlanAssociationName: pulumi.decodeOptionalInput(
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
