// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamLiveInputPlayback({
  /// The DASH manifest URL used to play live video, referencing the live input ID.
  final pulumi.Input<String?>? dash,

  /// The HLS manifest URL used to play live video, referencing the live input ID.
  final pulumi.Input<String?>? hls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dash': ?dash, 'hls': ?hls};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dash: pulumi.decodeOptionalInput(map['dash'], pulumi.decodeString),
      hls: pulumi.decodeOptionalInput(map['hls'], pulumi.decodeString),
    );
  }
}
