// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_stream_live_input_playback.dart';
import 'get_stream_live_input_recording.dart';
import 'get_stream_live_input_rtmps.dart';
import 'get_stream_live_input_rtmps_playback.dart';
import 'get_stream_live_input_srt.dart';
import 'get_stream_live_input_srt_playback.dart';
import 'get_stream_live_input_web_rtc.dart';
import 'get_stream_live_input_web_rtc_playback.dart';

/// Result data returned by getStreamLiveInput.
class const GetStreamLiveInputResult({
  /// Identifier.
  final String? accountId,

  /// The date and time the live input was created.
  final String? created,

  /// Indicates the number of days after which the live inputs recordings will be deleted. When a stream completes and the recording is ready, the value is used to calculate a scheduled deletion date for that recording. Omit the field to indicate no change, or include with a `null` value to remove an existing scheduled deletion.
  final double? deleteRecordingAfterDays,

  /// Indicates whether the live input is enabled and can accept streams.
  final bool? enabled,

  /// The date and time the live input keys were last rotated. Omitted for live inputs that have never had their keys rotated.
  final String? keysRotatedAt,

  /// A unique identifier for a live input.
  final String? liveInputIdentifier,

  /// A user modifiable key-value store used to reference other systems of record for managing live inputs.
  final String? meta,

  /// The date and time the live input was last modified.
  final String? modified,

  /// Details for playing a live input's broadcast using the HLS or DASH manifests. URLs reference the live input ID.
  final GetStreamLiveInputPlayback? playback,

  /// When enabled, the live stream is delivered using Low-Latency HLS (LL-HLS), reducing glass-to-glass latency for viewers at the cost of reduced player compatibility.
  final bool? preferLowLatency,

  /// Records the input to a Cloudflare Stream video. Behavior depends on the mode. In most cases, the video will initially be viewable as a live video and transition to on-demand after a condition is satisfied.
  final GetStreamLiveInputRecording? recording,

  /// Details for streaming to an live input using RTMPS.
  final GetStreamLiveInputRtmps? rtmps,

  /// Details for playback from an live input using RTMPS.
  final GetStreamLiveInputRtmpsPlayback? rtmpsPlayback,

  /// Details for streaming to a live input using SRT.
  final GetStreamLiveInputSrt? srt,

  /// Details for playback from an live input using SRT.
  final GetStreamLiveInputSrtPlayback? srtPlayback,

  /// The connection status of a live input.
  /// Available values: "connected", "reconnected", "reconnecting", "client*disconnect", "ttl*exceeded", "failed*to*connect", "failed*to*reconnect", "new*configuration*accepted".
  final String? status,

  /// A unique identifier for a live input.
  final String? uid,

  /// Details for streaming to a live input using WebRTC.
  final GetStreamLiveInputWebRtc? webRtc,

  /// Details for playback from a live input using WebRTC.
  final GetStreamLiveInputWebRtcPlayback? webRtcPlayback,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'created': ?created,
      'deleteRecordingAfterDays': ?deleteRecordingAfterDays,
      'enabled': ?enabled,
      'keysRotatedAt': ?keysRotatedAt,
      'liveInputIdentifier': ?liveInputIdentifier,
      'meta': ?meta,
      'modified': ?modified,
      'playback': ?playback?.toMap(),
      'preferLowLatency': ?preferLowLatency,
      'recording': ?recording?.toMap(),
      'rtmps': ?rtmps?.toMap(),
      'rtmpsPlayback': ?rtmpsPlayback?.toMap(),
      'srt': ?srt?.toMap(),
      'srtPlayback': ?srtPlayback?.toMap(),
      'status': ?status,
      'uid': ?uid,
      'webRtc': ?webRtc?.toMap(),
      'webRtcPlayback': ?webRtcPlayback?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      deleteRecordingAfterDays: pulumi.decodeOptional(
        map['deleteRecordingAfterDays'],
        pulumi.decodeNumber,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      keysRotatedAt: pulumi.decodeOptional(
        map['keysRotatedAt'],
        pulumi.decodeString,
      ),
      liveInputIdentifier: pulumi.decodeOptional(
        map['liveInputIdentifier'],
        pulumi.decodeString,
      ),
      meta: pulumi.decodeOptional(map['meta'], pulumi.decodeString),
      modified: pulumi.decodeOptional(map['modified'], pulumi.decodeString),
      playback: pulumi.decodeNullableObject(
        map['playback'],
        GetStreamLiveInputPlayback.fromMap,
      ),
      preferLowLatency: pulumi.decodeOptional(
        map['preferLowLatency'],
        pulumi.decodeBool,
      ),
      recording: pulumi.decodeNullableObject(
        map['recording'],
        GetStreamLiveInputRecording.fromMap,
      ),
      rtmps: pulumi.decodeNullableObject(
        map['rtmps'],
        GetStreamLiveInputRtmps.fromMap,
      ),
      rtmpsPlayback: pulumi.decodeNullableObject(
        map['rtmpsPlayback'],
        GetStreamLiveInputRtmpsPlayback.fromMap,
      ),
      srt: pulumi.decodeNullableObject(
        map['srt'],
        GetStreamLiveInputSrt.fromMap,
      ),
      srtPlayback: pulumi.decodeNullableObject(
        map['srtPlayback'],
        GetStreamLiveInputSrtPlayback.fromMap,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      webRtc: pulumi.decodeNullableObject(
        map['webRtc'],
        GetStreamLiveInputWebRtc.fromMap,
      ),
      webRtcPlayback: pulumi.decodeNullableObject(
        map['webRtcPlayback'],
        GetStreamLiveInputWebRtcPlayback.fromMap,
      ),
    );
  }
}
