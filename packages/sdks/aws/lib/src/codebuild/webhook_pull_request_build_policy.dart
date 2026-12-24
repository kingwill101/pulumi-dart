// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebhookPullRequestBuildPolicy({
  /// List of repository roles that have approval privileges for pull request builds when comment approval is required. This argument must be specified only when `requiresCommentApproval` is not `DISABLED`. See the [AWS documentation](https://docs.aws.amazon.com/codebuild/latest/userguide/pull-request-build-policy.html#pull-request-build-policy.configuration) for valid values and defaults.
  final pulumi.Input<List<String>?>? approverRoles,

  /// Specifies when comment-based approval is required before triggering a build on pull requests. Valid values are: `DISABLED`, `ALL_PULL_REQUESTS`, and `FORK_PULL_REQUESTS`.
  required final pulumi.Input<String> requiresCommentApproval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approverRoles': ?approverRoles,
      'requiresCommentApproval': requiresCommentApproval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approverRoles: pulumi.decodeOptionalInput(
        map['approverRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requiresCommentApproval: pulumi.decodeInput(
        map['requiresCommentApproval'],
        pulumi.decodeString,
      ),
    );
  }
}
