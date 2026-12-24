// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_issue_code_enum_value_response.dart';

/// Definition of ClusterIssue
class const ClusterIssueResponse({
  /// &lt;p&gt;The error code of the issue.&lt;/p&gt;
  final pulumi.Input<ClusterIssueCodeEnumValueResponse?>? code,

  /// &lt;p&gt;A description of the issue.&lt;/p&gt;
  final pulumi.Input<String?>? message,

  /// &lt;p&gt;The resource IDs that the issue relates to.&lt;/p&gt;
  final pulumi.Input<List<String>?>? resourceIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterIssueCodeEnumValueResponse,
            Map<String, dynamic>
          >(code, (value) => value.toMap()),
      'message': ?message,
      'resourceIds': ?resourceIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalObjectInput(
        map['code'],
        ClusterIssueCodeEnumValueResponse.fromMap,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      resourceIds: pulumi.decodeOptionalInput(
        map['resourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
