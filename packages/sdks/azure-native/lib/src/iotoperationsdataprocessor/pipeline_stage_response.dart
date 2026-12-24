// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Stage configurations for all Pipeline processing and output stages.
class const PipelineStageResponse({
  /// Description for stage.
  final pulumi.Input<String?>? description,

  /// Next stage in the pipeline. Not required if output stage.
  final pulumi.Input<List<String>?>? next,

  /// ARM resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'next': ?next,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      next: pulumi.decodeOptionalInput(
        map['next'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
