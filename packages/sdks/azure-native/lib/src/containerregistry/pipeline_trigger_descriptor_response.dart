// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_source_trigger_descriptor_response.dart';

class const PipelineTriggerDescriptorResponse({
  /// The source trigger that caused the pipeline run.
  final pulumi.Input<PipelineSourceTriggerDescriptorResponse?>? sourceTrigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceTrigger':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineSourceTriggerDescriptorResponse,
            Map<String, dynamic>
          >(sourceTrigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceTrigger: pulumi.decodeOptionalObjectInput(
        map['sourceTrigger'],
        PipelineSourceTriggerDescriptorResponse.fromMap,
      ),
    );
  }
}
