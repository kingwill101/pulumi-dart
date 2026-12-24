// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EvaluationGoldenTurnRootSpan({
  /// Output only. Key-value attributes associated with the span.
  final pulumi.Input<String?>? attributes,

  /// Output only. The child spans that are nested under this span.
  final pulumi.Input<String?>? childSpans,

  /// Output only. The duration of the span.
  final pulumi.Input<String?>? duration,

  /// Output only. The end time of the span.
  final pulumi.Input<String?>? endTime,

  /// Identifier. The unique identifier of the evaluation.
  /// Format: `projects/{project}/locations/{location}/apps/{app}/evaluations/{evaluation}`
  final pulumi.Input<String?>? name,

  /// Output only. The start time of the span.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'childSpans': ?childSpans,
      'duration': ?duration,
      'endTime': ?endTime,
      'name': ?name,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        pulumi.decodeString,
      ),
      childSpans: pulumi.decodeOptionalInput(
        map['childSpans'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
