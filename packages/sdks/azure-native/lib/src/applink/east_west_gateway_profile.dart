// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AppLinkMember east-west gateway profile.
class const EastWestGatewayProfile({
  /// East-West gateway visibility.
  required final pulumi.Input<dynamic> visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'visibility': visibility};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      visibility: pulumi.decodeInput(map['visibility'], (value) => value),
    );
  }
}
