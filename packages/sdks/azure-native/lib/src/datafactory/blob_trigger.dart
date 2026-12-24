// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_reference.dart';
import 'trigger_pipeline_reference.dart';

/// Trigger that runs every time the selected Blob container changes.
class const BlobTrigger({
  /// List of tags that can be used for describing the trigger.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Trigger description.
  final pulumi.Input<String?>? description,

  /// The path of the container/folder that will trigger the pipeline.
  required final pulumi.Input<String> folderPath,

  /// The Azure Storage linked service reference.
  required final pulumi.Input<LinkedServiceReference> linkedService,

  /// The max number of parallel files to handle when it is triggered.
  required final pulumi.Input<int> maxConcurrency,

  /// Pipelines that need to be started.
  final pulumi.Input<List<TriggerPipelineReference>?>? pipelines,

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
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedService, (value) => value.toMap()),
      'maxConcurrency': maxConcurrency,
      'pipelines':
          ?pulumi.Input.mapOptionalInputValue<
            List<TriggerPipelineReference>,
            List<Map<String, dynamic>>
          >(
            pipelines,
            (value) =>
                pulumi.Input.encodeList<
                  TriggerPipelineReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
        LinkedServiceReference.fromMap,
      ),
      maxConcurrency: pulumi.decodeInput(
        map['maxConcurrency'],
        pulumi.decodeInt,
      ),
      pipelines: pulumi.decodeOptionalInput(
        map['pipelines'],
        (value) =>
            pulumi.decodeObjectList(value, TriggerPipelineReference.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
