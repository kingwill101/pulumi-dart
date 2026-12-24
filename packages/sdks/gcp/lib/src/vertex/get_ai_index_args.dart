// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vertex_get_ai_index_get_ai_index_args_doc}
/// Arguments for getAiIndex.
/// {@endtemplate}
/// {@macro pulumi_vertex_get_ai_index_get_ai_index_args_doc}
class const GetAiIndexArgs({
  /// The name of the index.
  required final pulumi.Input<String> name,

  /// The ID of the project in which the resource belongs.
  final pulumi.Input<String?>? project,

  /// The region of the index.
  ///
  /// - - -
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'project': ?project,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
