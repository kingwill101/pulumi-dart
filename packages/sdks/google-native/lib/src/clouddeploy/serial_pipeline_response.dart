// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stage_response.dart';

/// SerialPipeline defines a sequential set of stages for a `DeliveryPipeline`.
class const SerialPipelineResponse({
  /// Each stage specifies configuration for a `Target`. The ordering of this list defines the promotion flow.
  required final pulumi.Input<List<StageResponse>> stages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stages':
          pulumi.Input.mapInputValue<
            List<StageResponse>,
            List<Map<String, dynamic>>
          >(
            stages,
            (value) =>
                pulumi.Input.encodeList<StageResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stages: pulumi.decodeInput(
        map['stages'],
        (value) => pulumi.decodeObjectList(value, StageResponse.fromMap),
      ),
    );
  }
}
