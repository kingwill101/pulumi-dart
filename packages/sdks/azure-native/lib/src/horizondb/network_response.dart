// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network properties.
class const NetworkResponse({
  /// The flag indicating whether public ip is requested.
  required final pulumi.Input<String> publicNetworkAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'publicNetworkAccess': publicNetworkAccess};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicNetworkAccess: pulumi.decodeInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
    );
  }
}
