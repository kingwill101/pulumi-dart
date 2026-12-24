// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_live_input_recording.dart';

/// {@template pulumi_index_stream_live_input_stream_live_input_args_doc}
/// The set of arguments for StreamLiveInput.
/// {@endtemplate}
/// {@macro pulumi_index_stream_live_input_stream_live_input_args_doc}
class const StreamLiveInputArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Sets the creator ID asssociated with this live input.
  final pulumi.Input<String?>? defaultCreator,

  /// Indicates the number of days after which the live inputs recordings will be deleted. When a stream completes and the recording is ready, the value is used to calculate a scheduled deletion date for that recording. Omit the field to indicate no change, or include with a `null` value to remove an existing scheduled deletion.
  final pulumi.Input<double?>? deleteRecordingAfterDays,

  /// Indicates whether the live input is enabled and can accept streams.
  final pulumi.Input<bool?>? enabled,

  /// A unique identifier for a live input.
  final pulumi.Input<String?>? liveInputIdentifier,

  /// A user modifiable key-value store used to reference other systems of record for managing live inputs.
  final pulumi.Input<String?>? meta,

  /// When enabled, the live stream is delivered using Low-Latency HLS (LL-HLS), reducing glass-to-glass latency for viewers at the cost of reduced player compatibility.
  final pulumi.Input<bool?>? preferLowLatency,

  /// Records the input to a Cloudflare Stream video. Behavior depends on the mode. In most cases, the video will initially be viewable as a live video and transition to on-demand after a condition is satisfied.
  final pulumi.Input<StreamLiveInputRecording?>? recording,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'defaultCreator': ?defaultCreator,
      'deleteRecordingAfterDays': ?deleteRecordingAfterDays,
      'enabled': ?enabled,
      'liveInputIdentifier': ?liveInputIdentifier,
      'meta': ?meta,
      'preferLowLatency': ?preferLowLatency,
      'recording':
          ?pulumi.Input.mapOptionalInputValue<
            StreamLiveInputRecording,
            Map<String, dynamic>
          >(recording, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      defaultCreator: pulumi.decodeOptionalInput(
        map['defaultCreator'],
        pulumi.decodeString,
      ),
      deleteRecordingAfterDays: pulumi.decodeOptionalInput(
        map['deleteRecordingAfterDays'],
        pulumi.decodeNumber,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      liveInputIdentifier: pulumi.decodeOptionalInput(
        map['liveInputIdentifier'],
        pulumi.decodeString,
      ),
      meta: pulumi.decodeOptionalInput(map['meta'], pulumi.decodeString),
      preferLowLatency: pulumi.decodeOptionalInput(
        map['preferLowLatency'],
        pulumi.decodeBool,
      ),
      recording: pulumi.decodeOptionalObjectInput(
        map['recording'],
        StreamLiveInputRecording.fromMap,
      ),
    );
  }
}
