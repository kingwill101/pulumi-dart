// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_stream_audio_track_stream_audio_track_args_doc}
/// The set of arguments for StreamAudioTrack.
/// {@endtemplate}
/// {@macro pulumi_index_stream_audio_track_stream_audio_track_args_doc}
class const StreamAudioTrackArgs({
  /// The account identifier tag.
  required final pulumi.Input<String> accountId,

  /// The unique identifier for an additional audio track.
  final pulumi.Input<String?>? audioIdentifier,

  /// Denotes whether the audio track will be played by default in a player.
  final pulumi.Input<bool?>? default_,

  /// A Cloudflare-generated unique identifier for a media item.
  required final pulumi.Input<String> identifier,

  /// A string to uniquely identify the track amongst other audio track labels for the specified video.
  final pulumi.Input<String?>? label,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'audioIdentifier': ?audioIdentifier,
      'default': ?default_,
      'identifier': identifier,
      'label': ?label,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      audioIdentifier: pulumi.decodeOptionalInput(
        map['audioIdentifier'],
        pulumi.decodeString,
      ),
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeBool),
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
    );
  }
}
