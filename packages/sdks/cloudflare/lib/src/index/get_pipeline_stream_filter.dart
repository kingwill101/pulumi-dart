// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPipelineStreamFilter({
  /// Sort direction.
  /// Available values: "asc", "desc".
  required final pulumi.Input<String> direction,

  /// Filters streams by name (case-insensitive substring).
  final pulumi.Input<String?>? name,

  /// Sorts streams by this field. Defaults to `createdAt`.
  /// Available values: "name", "createdAt".
  final pulumi.Input<String?>? orderBy,

  /// Specifies the public ID of the pipeline.
  final pulumi.Input<String?>? pipelineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': direction,
      'name': ?name,
      'orderBy': ?orderBy,
      'pipelineId': ?pipelineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orderBy: pulumi.decodeOptionalInput(map['orderBy'], pulumi.decodeString),
      pipelineId: pulumi.decodeOptionalInput(
        map['pipelineId'],
        pulumi.decodeString,
      ),
    );
  }
}
