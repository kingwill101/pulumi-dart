// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage.dart';

class const DeliveryPipelineSerialPipeline({
  /// Each stage specifies configuration for a `Target`. The ordering of this list defines the promotion flow.
  final pulumi.Input<List<DeliveryPipelineSerialPipelineStage>?>? stages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stages':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeliveryPipelineSerialPipelineStage>,
            List<Map<String, dynamic>>
          >(
            stages,
            (value) =>
                pulumi.Input.encodeList<
                  DeliveryPipelineSerialPipelineStage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stages: pulumi.decodeOptionalInput(
        map['stages'],
        (value) => pulumi.decodeObjectList(
          value,
          DeliveryPipelineSerialPipelineStage.fromMap,
        ),
      ),
    );
  }
}
