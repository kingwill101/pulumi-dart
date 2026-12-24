// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_stream_audio_track_get_stream_audio_track_args_doc}
/// Arguments for getStreamAudioTrack.
/// {@endtemplate}
/// {@macro pulumi_index_get_stream_audio_track_get_stream_audio_track_args_doc}
class const GetStreamAudioTrackArgs({
  /// The account identifier tag.
  required final pulumi.Input<String> accountId,

  /// A Cloudflare-generated unique identifier for a media item.
  required final pulumi.Input<String> identifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'identifier': identifier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
    );
  }
}
