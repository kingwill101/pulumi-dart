// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelDestinationMediaPackageSetting({
  /// ID of the channel in MediaPackage that is the destination for this output group.
  required final pulumi.Input<String> channelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'channelId': channelId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelId: pulumi.decodeInput(map['channelId'], pulumi.decodeString),
    );
  }
}
