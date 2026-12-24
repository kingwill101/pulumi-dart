// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_source_trigger_properties.dart';

class const PipelineTriggerProperties({
  /// The source trigger properties of the pipeline.
  final pulumi.Input<PipelineSourceTriggerProperties?>? sourceTrigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceTrigger':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineSourceTriggerProperties,
            Map<String, dynamic>
          >(sourceTrigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceTrigger: pulumi.decodeOptionalObjectInput(
        map['sourceTrigger'],
        PipelineSourceTriggerProperties.fromMap,
      ),
    );
  }
}
