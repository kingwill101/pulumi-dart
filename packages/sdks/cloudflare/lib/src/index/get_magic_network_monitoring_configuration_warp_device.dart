// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMagicNetworkMonitoringConfigurationWarpDevice({
  /// Unique identifier for the warp device.
  required final pulumi.Input<String> id,

  /// Name of the warp device.
  required final pulumi.Input<String> name,

  /// IPv4 CIDR of the router sourcing flow data associated with this warp device. Only /32 addresses are currently supported.
  required final pulumi.Input<String> routerIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'name': name, 'routerIp': routerIp};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      routerIp: pulumi.decodeInput(map['routerIp'], pulumi.decodeString),
    );
  }
}
