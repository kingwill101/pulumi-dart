// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class PipelineSinkUsedBy {
  /// Indicates the API URL of the pipeline.
  final pulumi.Input<String?>? href;
  /// Indicates the unique identifier of the pipeline.
  final pulumi.Input<String?>? id;
  /// Indicates the type of resource using this sink.
  /// Available values: "pipeline".
  final pulumi.Input<String?>? type;

  /// Creates a new [PipelineSinkUsedBy].
  /// [href] Indicates the API URL of the pipeline.
  /// [id] Indicates the unique identifier of the pipeline.
  /// [type] Indicates the type of resource using this sink.
  const PipelineSinkUsedBy({
    this.href,
    this.id,
    this.type,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'href': ?href,
      'id': ?id,
      'type': ?type,
    };
  }

  factory PipelineSinkUsedBy.fromMap(Map<String, dynamic> map) {
    return PipelineSinkUsedBy(
      href: (() { final guardedValue = map['href']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      id: (() { final guardedValue = map['id']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      type: (() { final guardedValue = map['type']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
