// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpnConnectionDetailCloudVpn({
  /// (Output)
  /// The created Cloud VPN gateway name.
  final pulumi.Input<String?>? gateway,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gateway': ?gateway};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gateway: pulumi.decodeOptionalInput(map['gateway'], pulumi.decodeString),
    );
  }
}
