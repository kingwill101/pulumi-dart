// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about the issue.
class const GoogleCloudContactcenterinsightsV1IssueAssignmentResponse({
  /// Immutable. Display name of the assigned issue. This field is set at time of analyis and immutable since then.
  required final pulumi.Input<String> displayName,

  /// Resource name of the assigned issue.
  required final pulumi.Input<String> issue,

  /// Score indicating the likelihood of the issue assignment. currently bounded on [0,1].
  required final pulumi.Input<double> score,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'issue': issue,
      'score': score,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      issue: pulumi.decodeInput(map['issue'], pulumi.decodeString),
      score: pulumi.decodeInput(map['score'], pulumi.decodeNumber),
    );
  }
}
