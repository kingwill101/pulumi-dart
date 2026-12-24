// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelLineLineChannel({
  /// The access token which is used to call the Line Channel API.
  required final pulumi.Input<String> accessToken,

  /// The secret which is used to access the Line Channel.
  required final pulumi.Input<String> secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accessToken': accessToken, 'secret': secret};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeInput(map['accessToken'], pulumi.decodeString),
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeString),
    );
  }
}
