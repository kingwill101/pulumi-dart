// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_audio_track_audio.dart';

/// Input properties used for looking up and filtering StreamAudioTrack resources.
class const StreamAudioTrackState({
  /// The account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// The unique identifier for an additional audio track.
  final pulumi.Input<String?>? audioIdentifier,

  /// Array of audio tracks for the video.
  final pulumi.Input<List<StreamAudioTrackAudio>?>? audios,

  /// Denotes whether the audio track will be played by default in a player.
  final pulumi.Input<bool?>? default_,

  /// A Cloudflare-generated unique identifier for a media item.
  final pulumi.Input<String?>? identifier,

  /// A string to uniquely identify the track amongst other audio track labels for the specified video.
  final pulumi.Input<String?>? label,

  /// Specifies the processing status of the video.
  /// Available values: "queued", "ready", "error".
  final pulumi.Input<String?>? status,

  /// A Cloudflare-generated unique identifier for a media item.
  final pulumi.Input<String?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'audioIdentifier': ?audioIdentifier,
      'audios':
          ?pulumi.Input.mapOptionalInputValue<
            List<StreamAudioTrackAudio>,
            List<Map<String, dynamic>>
          >(
            audios,
            (value) =>
                pulumi.Input.encodeList<
                  StreamAudioTrackAudio,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'default': ?default_,
      'identifier': ?identifier,
      'label': ?label,
      'status': ?status,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      audioIdentifier: pulumi.decodeOptionalInput(
        map['audioIdentifier'],
        pulumi.decodeString,
      ),
      audios: pulumi.decodeOptionalInput(
        map['audios'],
        (value) =>
            pulumi.decodeObjectList(value, StreamAudioTrackAudio.fromMap),
      ),
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeBool),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
