// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stage.dart';

/// SerialPipeline defines a sequential set of stages for a `DeliveryPipeline`.
class const SerialPipeline({
  /// Each stage specifies configuration for a `Target`. The ordering of this list defines the promotion flow.
  final pulumi.Input<List<Stage>?>? stages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stages':
          ?pulumi.Input.mapOptionalInputValue<
            List<Stage>,
            List<Map<String, dynamic>>
          >(
            stages,
            (value) => pulumi.Input.encodeList<Stage, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stages: pulumi.decodeOptionalInput(
        map['stages'],
        (value) => pulumi.decodeObjectList(value, Stage.fromMap),
      ),
    );
  }
}
