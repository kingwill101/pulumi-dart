// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_reference_response.dart';
import 'trigger_pipeline_reference_response.dart';

/// Trigger that runs every time the selected Blob container changes.
class const BlobTriggerResponse({
  /// List of tags that can be used for describing the trigger.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Trigger description.
  final pulumi.Input<String?>? description,

  /// The path of the container/folder that will trigger the pipeline.
  required final pulumi.Input<String> folderPath,

  /// The Azure Storage linked service reference.
  required final pulumi.Input<LinkedServiceReferenceResponse> linkedService,

  /// The max number of parallel files to handle when it is triggered.
  required final pulumi.Input<int> maxConcurrency,

  /// Pipelines that need to be started.
  final pulumi.Input<List<TriggerPipelineReferenceResponse>?>? pipelines,

  /// Indicates if trigger is running or not. Updated when Start/Stop APIs are called on the Trigger.
  required final pulumi.Input<String> runtimeState,

  /// Trigger type.
  /// Expected value is 'BlobTrigger'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'description': ?description,
      'folderPath': folderPath,
      'linkedService':
          pulumi.Input.mapInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedService, (value) => value.toMap()),
      'maxConcurrency': maxConcurrency,
      'pipelines':
          ?pulumi.Input.mapOptionalInputValue<
            List<TriggerPipelineReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            pipelines,
            (value) =>
                pulumi.Input.encodeList<
                  TriggerPipelineReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'runtimeState': runtimeState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      folderPath: pulumi.decodeInput(map['folderPath'], pulumi.decodeString),
      linkedService: pulumi.decodeObjectInput(
        map['linkedService'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      maxConcurrency: pulumi.decodeInput(
        map['maxConcurrency'],
        pulumi.decodeInt,
      ),
      pipelines: pulumi.decodeOptionalInput(
        map['pipelines'],
        (value) => pulumi.decodeObjectList(
          value,
          TriggerPipelineReferenceResponse.fromMap,
        ),
      ),
      runtimeState: pulumi.decodeInput(
        map['runtimeState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
