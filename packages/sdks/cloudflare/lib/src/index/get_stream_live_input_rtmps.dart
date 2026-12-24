// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStreamLiveInputRtmps({
  /// The secret key to use when streaming via RTMPS to a live input.
  required final pulumi.Input<String> streamKey,

  /// The RTMPS URL you provide to the broadcaster, which they stream live video to.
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
