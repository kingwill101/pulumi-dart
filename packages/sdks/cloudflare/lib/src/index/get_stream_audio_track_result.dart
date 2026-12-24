// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_stream_audio_track_audio.dart';

/// Result data returned by getStreamAudioTrack.
class const GetStreamAudioTrackResult({
  /// The account identifier tag.
  final String? accountId,

  /// Array of audio tracks for the video.
  final List<GetStreamAudioTrackAudio>? audios,

  /// A Cloudflare-generated unique identifier for a media item.
  final String? identifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'audios': ?switch (audios) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetStreamAudioTrackAudio,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'identifier': ?identifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      audios: pulumi.decodeOptional(
        map['audios'],
        (value) =>
            pulumi.decodeObjectList(value, GetStreamAudioTrackAudio.fromMap),
      ),
      identifier: pulumi.decodeOptional(map['identifier'], pulumi.decodeString),
    );
  }
}
