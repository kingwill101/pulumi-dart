// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_issue_assignment_response.dart';

/// The data for an issue match annotation.
class const GoogleCloudContactcenterinsightsV1IssueMatchDataResponse({
  /// Information about the issue's assignment.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1IssueAssignmentResponse
  >
  issueAssignment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issueAssignment':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1IssueAssignmentResponse,
            Map<String, dynamic>
          >(issueAssignment, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issueAssignment: pulumi.decodeObjectInput(
        map['issueAssignment'],
        GoogleCloudContactcenterinsightsV1IssueAssignmentResponse.fromMap,
      ),
    );
  }
}
