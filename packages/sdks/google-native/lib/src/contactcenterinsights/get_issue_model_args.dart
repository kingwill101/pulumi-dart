// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_contactcenterinsights_v1_get_issue_model_args_doc}
/// Arguments for getIssueModel.
/// {@endtemplate}
/// {@macro pulumi_contactcenterinsights_v1_get_issue_model_args_doc}
class const GetIssueModelArgs({
  required final pulumi.Input<String> issueModelId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issueModelId': issueModelId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issueModelId: pulumi.decodeInput(
        map['issueModelId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
