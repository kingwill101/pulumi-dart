// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_live_input_playback.dart';
import 'stream_live_input_recording.dart';
import 'stream_live_input_rtmps.dart';
import 'stream_live_input_rtmps_playback.dart';
import 'stream_live_input_srt.dart';
import 'stream_live_input_srt_playback.dart';
import 'stream_live_input_web_rtc.dart';
import 'stream_live_input_web_rtc_playback.dart';

/// Input properties used for looking up and filtering StreamLiveInput resources.
class const StreamLiveInputState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// The date and time the live input was created.
  final pulumi.Input<String?>? created,

  /// Sets the creator ID asssociated with this live input.
  final pulumi.Input<String?>? defaultCreator,

  /// Indicates the number of days after which the live inputs recordings will be deleted. When a stream completes and the recording is ready, the value is used to calculate a scheduled deletion date for that recording. Omit the field to indicate no change, or include with a `null` value to remove an existing scheduled deletion.
  final pulumi.Input<double?>? deleteRecordingAfterDays,

  /// Indicates whether the live input is enabled and can accept streams.
  final pulumi.Input<bool?>? enabled,

  /// The date and time the live input keys were last rotated. Omitted for live inputs that have never had their keys rotated.
  final pulumi.Input<String?>? keysRotatedAt,

  /// A unique identifier for a live input.
  final pulumi.Input<String?>? liveInputIdentifier,

  /// A user modifiable key-value store used to reference other systems of record for managing live inputs.
  final pulumi.Input<String?>? meta,

  /// The date and time the live input was last modified.
  final pulumi.Input<String?>? modified,

  /// Details for playing a live input's broadcast using the HLS or DASH manifests. URLs reference the live input ID.
  final pulumi.Input<StreamLiveInputPlayback?>? playback,

  /// When enabled, the live stream is delivered using Low-Latency HLS (LL-HLS), reducing glass-to-glass latency for viewers at the cost of reduced player compatibility.
  final pulumi.Input<bool?>? preferLowLatency,

  /// Records the input to a Cloudflare Stream video. Behavior depends on the mode. In most cases, the video will initially be viewable as a live video and transition to on-demand after a condition is satisfied.
  final pulumi.Input<StreamLiveInputRecording?>? recording,

  /// Details for streaming to an live input using RTMPS.
  final pulumi.Input<StreamLiveInputRtmps?>? rtmps,

  /// Details for playback from an live input using RTMPS.
  final pulumi.Input<StreamLiveInputRtmpsPlayback?>? rtmpsPlayback,

  /// Details for streaming to a live input using SRT.
  final pulumi.Input<StreamLiveInputSrt?>? srt,

  /// Details for playback from an live input using SRT.
  final pulumi.Input<StreamLiveInputSrtPlayback?>? srtPlayback,

  /// The connection status of a live input.
  /// Available values: "connected", "reconnected", "reconnecting", "client*disconnect", "ttl*exceeded", "failed*to*connect", "failed*to*reconnect", "new*configuration*accepted".
  final pulumi.Input<String?>? status,

  /// A unique identifier for a live input.
  final pulumi.Input<String?>? uid,

  /// Details for streaming to a live input using WebRTC.
  final pulumi.Input<StreamLiveInputWebRtc?>? webRtc,

  /// Details for playback from a live input using WebRTC.
  final pulumi.Input<StreamLiveInputWebRtcPlayback?>? webRtcPlayback,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'created': ?created,
      'defaultCreator': ?defaultCreator,
      'deleteRecordingAfterDays': ?deleteRecordingAfterDays,
      'enabled': ?enabled,
      'keysRotatedAt': ?keysRotatedAt,
      'liveInputIdentifier': ?liveInputIdentifier,
      'meta': ?meta,
      'modified': ?modified,
      'playback':
          ?pulumi.Input.mapOptionalInputValue<
            StreamLiveInputPlayback,
            Map<String, dynamic>
          >(playback, (value) => value.toMap()),
      'preferLowLatency': ?preferLowLatency,
      'recording':
          ?pulumi.Input.mapOptionalInputValue<
            StreamLiveInputRecording,
            Map<String, dynamic>
          >(recording, (value) => value.toMap()),
      'rtmps':
          ?pulumi.Input.mapOptionalInputValue<
            StreamLiveInputRtmps,
            Map<String, dynamic>
          >(rtmps, (value) => value.toMap()),
      'rtmpsPlayback':
          ?pulumi.Input.mapOptionalInputValue<
            StreamLiveInputRtmpsPlayback,
            Map<String, dynamic>
          >(rtmpsPlayback, (value) => value.toMap()),
      'srt':
          ?pulumi.Input.mapOptionalInputValue<
            StreamLiveInputSrt,
            Map<String, dynamic>
          >(srt, (value) => value.toMap()),
      'srtPlayback':
          ?pulumi.Input.mapOptionalInputValue<
            StreamLiveInputSrtPlayback,
            Map<String, dynamic>
          >(srtPlayback, (value) => value.toMap()),
      'status': ?status,
      'uid': ?uid,
      'webRtc':
          ?pulumi.Input.mapOptionalInputValue<
            StreamLiveInputWebRtc,
            Map<String, dynamic>
          >(webRtc, (value) => value.toMap()),
      'webRtcPlayback':
          ?pulumi.Input.mapOptionalInputValue<
            StreamLiveInputWebRtcPlayback,
            Map<String, dynamic>
          >(webRtcPlayback, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      defaultCreator: pulumi.decodeOptionalInput(
        map['defaultCreator'],
        pulumi.decodeString,
      ),
      deleteRecordingAfterDays: pulumi.decodeOptionalInput(
        map['deleteRecordingAfterDays'],
        pulumi.decodeNumber,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      keysRotatedAt: pulumi.decodeOptionalInput(
        map['keysRotatedAt'],
        pulumi.decodeString,
      ),
      liveInputIdentifier: pulumi.decodeOptionalInput(
        map['liveInputIdentifier'],
        pulumi.decodeString,
      ),
      meta: pulumi.decodeOptionalInput(map['meta'], pulumi.decodeString),
      modified: pulumi.decodeOptionalInput(
        map['modified'],
        pulumi.decodeString,
      ),
      playback: pulumi.decodeOptionalObjectInput(
        map['playback'],
        StreamLiveInputPlayback.fromMap,
      ),
      preferLowLatency: pulumi.decodeOptionalInput(
        map['preferLowLatency'],
        pulumi.decodeBool,
      ),
      recording: pulumi.decodeOptionalObjectInput(
        map['recording'],
        StreamLiveInputRecording.fromMap,
      ),
      rtmps: pulumi.decodeOptionalObjectInput(
        map['rtmps'],
        StreamLiveInputRtmps.fromMap,
      ),
      rtmpsPlayback: pulumi.decodeOptionalObjectInput(
        map['rtmpsPlayback'],
        StreamLiveInputRtmpsPlayback.fromMap,
      ),
      srt: pulumi.decodeOptionalObjectInput(
        map['srt'],
        StreamLiveInputSrt.fromMap,
      ),
      srtPlayback: pulumi.decodeOptionalObjectInput(
        map['srtPlayback'],
        StreamLiveInputSrtPlayback.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      webRtc: pulumi.decodeOptionalObjectInput(
        map['webRtc'],
        StreamLiveInputWebRtc.fromMap,
      ),
      webRtcPlayback: pulumi.decodeOptionalObjectInput(
        map['webRtcPlayback'],
        StreamLiveInputWebRtcPlayback.fromMap,
      ),
    );
  }
}
