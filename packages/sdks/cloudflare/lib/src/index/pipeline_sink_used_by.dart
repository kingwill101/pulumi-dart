// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineSinkUsedBy({
  /// Indicates the API URL of the pipeline.
  final pulumi.Input<String?>? href,

  /// Indicates the unique identifier of the pipeline.
  final pulumi.Input<String?>? id,

  /// Indicates the type of resource using this sink.
  /// Available values: "pipeline".
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'href': ?href, 'id': ?id, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      href: pulumi.decodeOptionalInput(map['href'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
