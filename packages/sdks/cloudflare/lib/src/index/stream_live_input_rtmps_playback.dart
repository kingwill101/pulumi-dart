// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamLiveInputRtmpsPlayback({
  /// The secret key to use for playback via RTMPS.
  final pulumi.Input<String?>? streamKey,

  /// The URL used to play live video over RTMPS.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'streamKey': ?streamKey, 'url': ?url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      streamKey: pulumi.decodeOptionalInput(
        map['streamKey'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
