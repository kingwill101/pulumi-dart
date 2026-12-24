// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStreamsResultPlayback({
  /// DASH Media Presentation Description for the video.
  required final pulumi.Input<String> dash,

  /// The HLS manifest for the video.
  required final pulumi.Input<String> hls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dash': dash, 'hls': hls};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dash: pulumi.decodeInput(map['dash'], pulumi.decodeString),
      hls: pulumi.decodeInput(map['hls'], pulumi.decodeString),
    );
  }
}
