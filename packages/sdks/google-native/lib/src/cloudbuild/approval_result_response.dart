// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ApprovalResult describes the decision and associated metadata of a manual approval of a build.
class const ApprovalResultResponse({
  /// The time when the approval decision was made.
  required final pulumi.Input<String> approvalTime,

  /// Email of the user that called the ApproveBuild API to approve or reject a build at the time that the API was called.
  required final pulumi.Input<String> approverAccount,

  /// Optional. An optional comment for this manual approval result.
  required final pulumi.Input<String> comment,

  /// The decision of this manual approval.
  required final pulumi.Input<String> decision,

  /// Optional. An optional URL tied to this manual approval result. This field is essentially the same as comment, except that it will be rendered by the UI differently. An example use case is a link to an external job that approved this Build.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalTime': approvalTime,
      'approverAccount': approverAccount,
      'comment': comment,
      'decision': decision,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalTime: pulumi.decodeInput(
        map['approvalTime'],
        pulumi.decodeString,
      ),
      approverAccount: pulumi.decodeInput(
        map['approverAccount'],
        pulumi.decodeString,
      ),
      comment: pulumi.decodeInput(map['comment'], pulumi.decodeString),
      decision: pulumi.decodeInput(map['decision'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
