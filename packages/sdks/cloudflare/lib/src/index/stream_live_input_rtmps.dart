// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamLiveInputRtmps({
  /// The secret key to use when streaming via RTMPS to a live input.
  final pulumi.Input<String?>? streamKey,

  /// The RTMPS URL you provide to the broadcaster, which they stream live video to.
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
