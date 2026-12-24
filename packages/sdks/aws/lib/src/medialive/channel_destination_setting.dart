// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelDestinationSetting({
  /// Key used to extract the password from EC2 Parameter store.
  final pulumi.Input<String?>? passwordParam,

  /// Stream name for RTMP destinations (URLs of type `rtmp://`).
  final pulumi.Input<String?>? streamName,

  /// URL for the destination.
  final pulumi.Input<String?>? url,

  /// Username for the destination.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'passwordParam': ?passwordParam,
      'streamName': ?streamName,
      'url': ?url,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passwordParam: pulumi.decodeOptionalInput(
        map['passwordParam'],
        pulumi.decodeString,
      ),
      streamName: pulumi.decodeOptionalInput(
        map['streamName'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
