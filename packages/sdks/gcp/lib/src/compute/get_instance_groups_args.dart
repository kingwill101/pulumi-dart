// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_instance_groups_get_instance_groups_args_doc}
/// Arguments for getInstanceGroups.
/// {@endtemplate}
/// {@macro pulumi_compute_get_instance_groups_get_instance_groups_args_doc}
class const GetInstanceGroupsArgs({
  /// A string filter as defined in the [REST API](https://cloud.google.com/compute/docs/reference/rest/v1/instanceGroups/list#query-parameters).
  final pulumi.Input<String?>? filter,

  /// The ID of the project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The zone of the instance groups. If
  /// it is not provided, the provider zone is used.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'project': ?project,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
