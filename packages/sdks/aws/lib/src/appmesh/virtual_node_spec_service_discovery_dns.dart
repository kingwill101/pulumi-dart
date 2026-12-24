// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualNodeSpecServiceDiscoveryDns({
  /// DNS host name for your virtual node.
  required final pulumi.Input<String> hostname,

  /// Preferred IP version that this virtual node uses. Valid values: `IPv6_PREFERRED`, `IPv4_PREFERRED`, `IPv4_ONLY`, `IPv6_ONLY`.
  final pulumi.Input<String?>? ipPreference,

  /// DNS response type for the virtual node. Valid values: `LOADBALANCER`, `ENDPOINTS`.
  final pulumi.Input<String?>? responseType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': hostname,
      'ipPreference': ?ipPreference,
      'responseType': ?responseType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      ipPreference: pulumi.decodeOptionalInput(
        map['ipPreference'],
        pulumi.decodeString,
      ),
      responseType: pulumi.decodeOptionalInput(
        map['responseType'],
        pulumi.decodeString,
      ),
    );
  }
}
