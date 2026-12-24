// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_blob_event_pipeline.dart';

/// {@template pulumi_datafactory_trigger_blob_event_trigger_blob_event_args_doc}
/// The set of arguments for TriggerBlobEvent.
/// {@endtemplate}
/// {@macro pulumi_datafactory_trigger_blob_event_trigger_blob_event_args_doc}
class const TriggerBlobEventArgs({
  /// Specifies if the Data Factory Blob Event Trigger is activated. Defaults to `true`.
  final pulumi.Input<bool?>? activated,

  /// A map of additional properties to associate with the Data Factory Blob Event Trigger.
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// List of tags that can be used for describing the Data Factory Blob Event Trigger.
  final pulumi.Input<List<String>?>? annotations,

  /// The pattern that blob path starts with for trigger to fire.
  final pulumi.Input<String?>? blobPathBeginsWith,

  /// The pattern that blob path ends with for trigger to fire.
  ///
  /// &gt; **Note:** At least one of `blobPathBeginsWith` and `blobPathEndsWith` must be set.
  final pulumi.Input<String?>? blobPathEndsWith,

  /// The ID of Data Factory in which to associate the Trigger with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Blob Event Trigger.
  final pulumi.Input<String?>? description,

  /// List of events that will fire this trigger. Possible values are `Microsoft.Storage.BlobCreated` and `Microsoft.Storage.BlobDeleted`.
  required final pulumi.Input<List<String>> events,

  /// are blobs with zero bytes ignored?
  final pulumi.Input<bool?>? ignoreEmptyBlobs,

  /// Specifies the name of the Data Factory Blob Event Trigger. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `pipeline` blocks as defined below.
  required final pulumi.Input<List<TriggerBlobEventPipeline>> pipelines,

  /// The ID of Storage Account in which blob event will be listened. Changing this forces a new resource.
  required final pulumi.Input<String> storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activated': ?activated,
      'additionalProperties': ?additionalProperties,
      'annotations': ?annotations,
      'blobPathBeginsWith': ?blobPathBeginsWith,
      'blobPathEndsWith': ?blobPathEndsWith,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'events': events,
      'ignoreEmptyBlobs': ?ignoreEmptyBlobs,
      'name': ?name,
      'pipelines':
          pulumi.Input.mapInputValue<
            List<TriggerBlobEventPipeline>,
            List<Map<String, dynamic>>
          >(
            pipelines,
            (value) =>
                pulumi.Input.encodeList<
                  TriggerBlobEventPipeline,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageAccountId': storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activated: pulumi.decodeOptionalInput(
        map['activated'],
        pulumi.decodeBool,
      ),
      additionalProperties: pulumi.decodeOptionalInput(
        map['additionalProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      blobPathBeginsWith: pulumi.decodeOptionalInput(
        map['blobPathBeginsWith'],
        pulumi.decodeString,
      ),
      blobPathEndsWith: pulumi.decodeOptionalInput(
        map['blobPathEndsWith'],
        pulumi.decodeString,
      ),
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pipelines: pulumi.decodeInput(
        map['pipelines'],
        (value) =>
            pulumi.decodeObjectList(value, TriggerBlobEventPipeline.fromMap),
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
