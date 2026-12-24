// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStreamLiveInputRtmpsPlayback({
  /// The secret key to use for playback via RTMPS.
  required final pulumi.Input<String> streamKey,

  /// The URL used to play live video over RTMPS.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'streamKey': streamKey, 'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      streamKey: pulumi.decodeInput(map['streamKey'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
