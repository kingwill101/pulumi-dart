// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_node_types_get_node_types_args_doc}
/// Arguments for getNodeTypes.
/// {@endtemplate}
/// {@macro pulumi_compute_get_node_types_get_node_types_args_doc}
class const GetNodeTypesArgs({
  /// ID of the project to list available node types for.
  /// Should match the project the nodes of this type will be deployed to.
  /// Defaults to the project that the provider is authenticated with.
  final pulumi.Input<String?>? project,

  /// The zone to list node types for. Should be in zone of intended node groups and region of referencing node template. If `zone` is not specified, the provider-level zone must be set and is used
  /// instead.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'zone': ?zone};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
