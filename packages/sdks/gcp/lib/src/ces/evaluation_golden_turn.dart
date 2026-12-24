// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_golden_turn_root_span.dart';
import 'evaluation_golden_turn_step.dart';

class const EvaluationGoldenTurn({
  /// (Output)
  /// The root span of the golden turn for processing and maintaining audio information.
  /// Structure is documented below.
  final pulumi.Input<List<EvaluationGoldenTurnRootSpan>?>? rootSpans,

  /// The sequence of steps required to replay a golden conversation turn.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedGoldenTurnsRootSpan"&gt;&lt;/a&gt;The `rootSpan` block contains:
  required final pulumi.Input<List<EvaluationGoldenTurnStep>> steps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rootSpans':
          ?pulumi.Input.mapOptionalInputValue<
            List<EvaluationGoldenTurnRootSpan>,
            List<Map<String, dynamic>>
          >(
            rootSpans,
            (value) =>
                pulumi.Input.encodeList<
                  EvaluationGoldenTurnRootSpan,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'steps':
          pulumi.Input.mapInputValue<
            List<EvaluationGoldenTurnStep>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<
                  EvaluationGoldenTurnStep,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rootSpans: pulumi.decodeOptionalInput(
        map['rootSpans'],
        (value) => pulumi.decodeObjectList(
          value,
          EvaluationGoldenTurnRootSpan.fromMap,
        ),
      ),
      steps: pulumi.decodeInput(
        map['steps'],
        (value) =>
            pulumi.decodeObjectList(value, EvaluationGoldenTurnStep.fromMap),
      ),
    );
  }
}
