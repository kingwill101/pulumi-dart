// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamLiveInputWebRtc({
  /// The WebRTC URL you provide to the broadcaster, which they stream live video to.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'url': ?url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
