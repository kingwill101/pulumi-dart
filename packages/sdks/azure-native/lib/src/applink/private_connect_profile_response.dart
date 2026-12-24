// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AppLinkMember private connect profile.
class const PrivateConnectProfileResponse({
  /// Delegated Subnet to AppLink.
  required final pulumi.Input<String> subnetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subnetResourceId': subnetResourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnetResourceId: pulumi.decodeInput(
        map['subnetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
