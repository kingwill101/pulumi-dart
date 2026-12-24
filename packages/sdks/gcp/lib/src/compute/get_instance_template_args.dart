// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_instance_template_get_instance_template_args_doc}
/// Arguments for getInstanceTemplate.
/// {@endtemplate}
/// {@macro pulumi_compute_get_instance_template_get_instance_template_args_doc}
class const GetInstanceTemplateArgs({
  /// A filter to retrieve the instance templates.
  /// See [API filter parameter documentation](https://cloud.google.com/compute/docs/reference/rest/v1/instanceTemplates/list#body.QUERY_PARAMETERS.filter) for reference.
  /// If multiple instance templates match, either adjust the filter or specify `mostRecent`.
  /// One of `name`, `filter` or `selfLinkUnique` must be provided.
  final pulumi.Input<String?>? filter,

  /// If `filter` is provided, ensures the most recent template is returned when multiple instance templates match. One of `name`, `filter` or `selfLinkUnique` must be provided.
  final pulumi.Input<bool?>? mostRecent,

  /// The name of the instance template. One of `name`, `filter` or `selfLinkUnique` must be provided.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If `project` is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The selfLinkUnique URI of the instance template. One of `name`, `filter` or `selfLinkUnique` must be provided.
  final pulumi.Input<String?>? selfLinkUnique,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'mostRecent': ?mostRecent,
      'name': ?name,
      'project': ?project,
      'selfLinkUnique': ?selfLinkUnique,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      mostRecent: pulumi.decodeOptionalInput(
        map['mostRecent'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      selfLinkUnique: pulumi.decodeOptionalInput(
        map['selfLinkUnique'],
        pulumi.decodeString,
      ),
    );
  }
}
