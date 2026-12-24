// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_alertsmanagement_list_issue_resources_args_doc}
/// Arguments for listIssueResources.
/// {@endtemplate}
/// {@macro pulumi_alertsmanagement_list_issue_resources_args_doc}
class const ListIssueResourcesArgs({
  /// The filter to apply on the operation. For example, to filter by relevance, use "$filter=relevance eq 'Relevant'"
  final pulumi.Input<String?>? filter,

  /// The name of the IssueResource
  required final pulumi.Input<String> issueName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'issueName': issueName,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      issueName: pulumi.decodeInput(map['issueName'], pulumi.decodeString),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
