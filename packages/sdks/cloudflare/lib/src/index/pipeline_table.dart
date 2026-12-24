// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineTable({
  /// Unique identifier for the connection (stream or sink).
  final pulumi.Input<String?>? id,

  /// Latest available version of the connection.
  final pulumi.Input<int?>? latest,

  /// Name of the connection.
  final pulumi.Input<String?>? name,

  /// Type of the connection.
  /// Available values: "stream", "sink".
  final pulumi.Input<String?>? type,

  /// Current version of the connection used by this pipeline.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'latest': ?latest,
      'name': ?name,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      latest: pulumi.decodeOptionalInput(map['latest'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
