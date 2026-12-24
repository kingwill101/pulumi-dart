// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_source_trigger_properties_response.dart';

class const PipelineTriggerPropertiesResponse({
  /// The source trigger properties of the pipeline.
  final pulumi.Input<PipelineSourceTriggerPropertiesResponse?>? sourceTrigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceTrigger':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineSourceTriggerPropertiesResponse,
            Map<String, dynamic>
          >(sourceTrigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceTrigger: pulumi.decodeOptionalObjectInput(
        map['sourceTrigger'],
        PipelineSourceTriggerPropertiesResponse.fromMap,
      ),
    );
  }
}
