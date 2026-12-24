// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_issue_response.dart';

/// Definition of ClusterHealth
class const ClusterHealthResponse({
  /// &lt;p&gt;An object representing the health issues of your local Amazon EKS cluster on an Amazon Web Services Outpost.&lt;/p&gt;
  final pulumi.Input<List<ClusterIssueResponse>?>? issues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issues':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterIssueResponse>,
            List<Map<String, dynamic>>
          >(
            issues,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterIssueResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issues: pulumi.decodeOptionalInput(
        map['issues'],
        (value) => pulumi.decodeObjectList(value, ClusterIssueResponse.fromMap),
      ),
    );
  }
}
