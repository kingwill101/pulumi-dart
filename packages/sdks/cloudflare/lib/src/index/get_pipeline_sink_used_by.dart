// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetPipelineSinkUsedBy {
  /// Indicates the API URL of the pipeline.
  final pulumi.Input<String> href;
  /// Indicates the unique identifier of the pipeline.
  final pulumi.Input<String> id;
  /// Indicates the type of resource using this sink.
  /// Available values: "pipeline".
  final pulumi.Input<String> type;

  /// Creates a new [GetPipelineSinkUsedBy].
  /// [href] Indicates the API URL of the pipeline.
  /// [id] Indicates the unique identifier of the pipeline.
  /// [type] Indicates the type of resource using this sink.
  const GetPipelineSinkUsedBy({
    required this.href,
    required this.id,
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'href': href,
      'id': id,
      'type': type,
    };
  }

  factory GetPipelineSinkUsedBy.fromMap(Map<String, dynamic> map) {
    return GetPipelineSinkUsedBy(
      href: pulumi.Input.fromValue(map['href'] as String),
      id: pulumi.Input.fromValue(map['id'] as String),
      type: pulumi.Input.fromValue(map['type'] as String),
    );
  }
}
