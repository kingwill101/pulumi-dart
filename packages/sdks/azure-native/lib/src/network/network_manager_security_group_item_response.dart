// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network manager security group item.
class const NetworkManagerSecurityGroupItemResponse({
  /// Network manager group Id.
  required final pulumi.Input<String> networkGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'networkGroupId': networkGroupId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkGroupId: pulumi.decodeInput(
        map['networkGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
