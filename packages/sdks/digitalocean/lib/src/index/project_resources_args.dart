// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_project_resources_project_resources_args_doc}
/// The set of arguments for ProjectResources.
/// {@endtemplate}
/// {@macro pulumi_index_project_resources_project_resources_args_doc}
class const ProjectResourcesArgs({
  /// the ID of the project
  required final pulumi.Input<String> project,

  /// a list of uniform resource names (URNs) for the resources associated with the project
  required final pulumi.Input<List<String>> resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': project, 'resources': resources};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
