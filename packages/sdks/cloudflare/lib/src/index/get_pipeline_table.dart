// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPipelineTable({
  /// Unique identifier for the connection (stream or sink).
  required final pulumi.Input<String> id,

  /// Latest available version of the connection.
  required final pulumi.Input<int> latest,

  /// Name of the connection.
  required final pulumi.Input<String> name,

  /// Type of the connection.
  /// Available values: "stream", "sink".
  required final pulumi.Input<String> type,

  /// Current version of the connection used by this pipeline.
  required final pulumi.Input<int> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'latest': latest,
      'name': name,
      'type': type,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      latest: pulumi.decodeInput(map['latest'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeInt),
    );
  }
}
