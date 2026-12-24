// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_projects_get_project_get_project_args_doc}
/// Arguments for getProject.
/// {@endtemplate}
/// {@macro pulumi_projects_get_project_get_project_args_doc}
class const GetProjectArgs({
  /// A string filter as defined in the [REST API](https://docs.cloud.google.com/resource-manager/reference/rest/v1/projects/list#query-parameters).
  required final pulumi.Input<String> filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filter': filter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(filter: pulumi.decodeInput(map['filter'], pulumi.decodeString));
  }
}
