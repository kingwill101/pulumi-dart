// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_issue_assignment_response.dart';

/// Issue Modeling result on a conversation.
class const GoogleCloudContactcenterinsightsV1IssueModelResultResponse({
  /// Issue model that generates the result. Format: projects/{project}/locations/{location}/issueModels/{issue_model}
  required final pulumi.Input<String> issueModel,

  /// All the matched issues.
  required final pulumi.Input<
    List<GoogleCloudContactcenterinsightsV1IssueAssignmentResponse>
  >
  issues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issueModel': issueModel,
      'issues':
          pulumi.Input.mapInputValue<
            List<GoogleCloudContactcenterinsightsV1IssueAssignmentResponse>,
            List<Map<String, dynamic>>
          >(
            issues,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContactcenterinsightsV1IssueAssignmentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issueModel: pulumi.decodeInput(map['issueModel'], pulumi.decodeString),
      issues: pulumi.decodeInput(
        map['issues'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContactcenterinsightsV1IssueAssignmentResponse.fromMap,
        ),
      ),
    );
  }
}
