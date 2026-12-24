// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_pipeline_reference_response.dart';

/// Trigger that runs every time a Blob event occurs.
class const BlobEventsTriggerResponse({
  /// List of tags that can be used for describing the trigger.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The blob path must begin with the pattern provided for trigger to fire. For example, '/records/blobs/december/' will only fire the trigger for blobs in the december folder under the records container. At least one of these must be provided: blobPathBeginsWith, blobPathEndsWith.
  final pulumi.Input<String?>? blobPathBeginsWith,

  /// The blob path must end with the pattern provided for trigger to fire. For example, 'december/boxes.csv' will only fire the trigger for blobs named boxes in a december folder. At least one of these must be provided: blobPathBeginsWith, blobPathEndsWith.
  final pulumi.Input<String?>? blobPathEndsWith,

  /// Trigger description.
  final pulumi.Input<String?>? description,

  /// The type of events that cause this trigger to fire.
  required final pulumi.Input<List<String>> events,

  /// If set to true, blobs with zero bytes will be ignored.
  final pulumi.Input<bool?>? ignoreEmptyBlobs,

  /// Pipelines that need to be started.
  final pulumi.Input<List<TriggerPipelineReferenceResponse>?>? pipelines,

  /// Indicates if trigger is running or not. Updated when Start/Stop APIs are called on the Trigger.
  required final pulumi.Input<String> runtimeState,

  /// The ARM resource ID of the Storage Account.
  required final pulumi.Input<String> scope,

  /// Trigger type.
  /// Expected value is 'BlobEventsTrigger'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'blobPathBeginsWith': ?blobPathBeginsWith,
      'blobPathEndsWith': ?blobPathEndsWith,
      'description': ?description,
      'events': events,
      'ignoreEmptyBlobs': ?ignoreEmptyBlobs,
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
      'scope': scope,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      blobPathBeginsWith: pulumi.decodeOptionalInput(
        map['blobPathBeginsWith'],
        pulumi.decodeString,
      ),
      blobPathEndsWith: pulumi.decodeOptionalInput(
        map['blobPathEndsWith'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      events: pulumi.decodeInput(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ignoreEmptyBlobs: pulumi.decodeOptionalInput(
        map['ignoreEmptyBlobs'],
        pulumi.decodeBool,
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
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
