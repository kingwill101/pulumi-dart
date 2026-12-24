// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securesourcemanager_branch_rule_branch_rule_args_doc}
/// The set of arguments for BranchRule.
/// {@endtemplate}
/// {@macro pulumi_securesourcemanager_branch_rule_branch_rule_args_doc}
class const BranchRuleArgs({
  /// Determines if allow stale reviews or approvals before merging to the branch.
  final pulumi.Input<bool?>? allowStaleReviews,

  /// The ID for the BranchRule.
  required final pulumi.Input<String> branchRuleId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Determines if the branch rule is disabled or not.
  final pulumi.Input<bool?>? disabled,

  /// The BranchRule matches branches based on the specified regular expression. Use .* to match all branches.
  required final pulumi.Input<String> includePattern,

  /// The location for the Repository.
  required final pulumi.Input<String> location,

  /// The minimum number of approvals required for the branch rule to be matched.
  final pulumi.Input<int?>? minimumApprovalsCount,

  /// The minimum number of reviews required for the branch rule to be matched.
  final pulumi.Input<int?>? minimumReviewsCount,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The ID for the Repository.
  required final pulumi.Input<String> repositoryId,

  /// Determines if require comments resolved before merging to the branch.
  final pulumi.Input<bool?>? requireCommentsResolved,

  /// Determines if require linear history before merging to the branch.
  final pulumi.Input<bool?>? requireLinearHistory,

  /// Determines if the branch rule requires a pull request or not.
  final pulumi.Input<bool?>? requirePullRequest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowStaleReviews': ?allowStaleReviews,
      'branchRuleId': branchRuleId,
      'deletionPolicy': ?deletionPolicy,
      'disabled': ?disabled,
      'includePattern': includePattern,
      'location': location,
      'minimumApprovalsCount': ?minimumApprovalsCount,
      'minimumReviewsCount': ?minimumReviewsCount,
      'project': ?project,
      'repositoryId': repositoryId,
      'requireCommentsResolved': ?requireCommentsResolved,
      'requireLinearHistory': ?requireLinearHistory,
      'requirePullRequest': ?requirePullRequest,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowStaleReviews: pulumi.decodeOptionalInput(
        map['allowStaleReviews'],
        pulumi.decodeBool,
      ),
      branchRuleId: pulumi.decodeInput(
        map['branchRuleId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      includePattern: pulumi.decodeInput(
        map['includePattern'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      minimumApprovalsCount: pulumi.decodeOptionalInput(
        map['minimumApprovalsCount'],
        pulumi.decodeInt,
      ),
      minimumReviewsCount: pulumi.decodeOptionalInput(
        map['minimumReviewsCount'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      requireCommentsResolved: pulumi.decodeOptionalInput(
        map['requireCommentsResolved'],
        pulumi.decodeBool,
      ),
      requireLinearHistory: pulumi.decodeOptionalInput(
        map['requireLinearHistory'],
        pulumi.decodeBool,
      ),
      requirePullRequest: pulumi.decodeOptionalInput(
        map['requirePullRequest'],
        pulumi.decodeBool,
      ),
    );
  }
}
