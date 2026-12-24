// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamAudioTrackAudio({
  /// Denotes whether the audio track will be played by default in a player.
  final pulumi.Input<bool?>? default_,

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
      'default': ?default_,
      'label': ?label,
      'status': ?status,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeBool),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
