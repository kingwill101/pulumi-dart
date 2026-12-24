// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStreamLiveInputPlayback({
  /// The DASH manifest URL used to play live video, referencing the live input ID.
  required final pulumi.Input<String> dash,

  /// The HLS manifest URL used to play live video, referencing the live input ID.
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
