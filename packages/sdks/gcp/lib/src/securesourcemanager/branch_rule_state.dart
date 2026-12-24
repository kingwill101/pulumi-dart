// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering BranchRule resources.
class const BranchRuleState({
  /// Determines if allow stale reviews or approvals before merging to the branch.
  final pulumi.Input<bool?>? allowStaleReviews,

  /// The ID for the BranchRule.
  final pulumi.Input<String?>? branchRuleId,

  /// Time the BranchRule was created in UTC.
  final pulumi.Input<String?>? createTime,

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
  final pulumi.Input<String?>? includePattern,

  /// The location for the Repository.
  final pulumi.Input<String?>? location,

  /// The minimum number of approvals required for the branch rule to be matched.
  final pulumi.Input<int?>? minimumApprovalsCount,

  /// The minimum number of reviews required for the branch rule to be matched.
  final pulumi.Input<int?>? minimumReviewsCount,

  /// The resource name for the BranchRule.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The ID for the Repository.
  final pulumi.Input<String?>? repositoryId,

  /// Determines if require comments resolved before merging to the branch.
  final pulumi.Input<bool?>? requireCommentsResolved,

  /// Determines if require linear history before merging to the branch.
  final pulumi.Input<bool?>? requireLinearHistory,

  /// Determines if the branch rule requires a pull request or not.
  final pulumi.Input<bool?>? requirePullRequest,

  /// Unique identifier of the BranchRule.
  final pulumi.Input<String?>? uid,

  /// Time the BranchRule was updated in UTC.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowStaleReviews': ?allowStaleReviews,
      'branchRuleId': ?branchRuleId,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'disabled': ?disabled,
      'includePattern': ?includePattern,
      'location': ?location,
      'minimumApprovalsCount': ?minimumApprovalsCount,
      'minimumReviewsCount': ?minimumReviewsCount,
      'name': ?name,
      'project': ?project,
      'repositoryId': ?repositoryId,
      'requireCommentsResolved': ?requireCommentsResolved,
      'requireLinearHistory': ?requireLinearHistory,
      'requirePullRequest': ?requirePullRequest,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowStaleReviews: pulumi.decodeOptionalInput(
        map['allowStaleReviews'],
        pulumi.decodeBool,
      ),
      branchRuleId: pulumi.decodeOptionalInput(
        map['branchRuleId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      includePattern: pulumi.decodeOptionalInput(
        map['includePattern'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      minimumApprovalsCount: pulumi.decodeOptionalInput(
        map['minimumApprovalsCount'],
        pulumi.decodeInt,
      ),
      minimumReviewsCount: pulumi.decodeOptionalInput(
        map['minimumReviewsCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeOptionalInput(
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
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
