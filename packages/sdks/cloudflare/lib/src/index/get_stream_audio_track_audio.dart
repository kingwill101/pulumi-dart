// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStreamAudioTrackAudio({
  /// Denotes whether the audio track will be played by default in a player.
  required final pulumi.Input<bool> default_,

  /// A string to uniquely identify the track amongst other audio track labels for the specified video.
  required final pulumi.Input<String> label,

  /// Specifies the processing status of the video.
  /// Available values: "queued", "ready", "error".
  required final pulumi.Input<String> status,

  /// A Cloudflare-generated unique identifier for a media item.
  required final pulumi.Input<String> uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': default_,
      'label': label,
      'status': status,
      'uid': uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeInput(map['default'], pulumi.decodeBool),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
    );
  }
}
