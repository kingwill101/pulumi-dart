// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsThumbnailConfiguration({
  /// Enables the thumbnail feature, which generates thumbnails of the incoming video in each pipeline in the channel. Valid values are `AUTO` and `DISABLED`.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'state': state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(state: pulumi.decodeInput(map['state'], pulumi.decodeString));
  }
}
