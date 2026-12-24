// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualNodeSpecServiceDiscoveryDn({
  /// DNS host name for your virtual node.
  required final pulumi.Input<String> hostname,

  /// Preferred IP version that this virtual node uses.
  required final pulumi.Input<String> ipPreference,

  /// DNS response type for the virtual node.
  required final pulumi.Input<String> responseType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': hostname,
      'ipPreference': ipPreference,
      'responseType': responseType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      ipPreference: pulumi.decodeInput(
        map['ipPreference'],
        pulumi.decodeString,
      ),
      responseType: pulumi.decodeInput(
        map['responseType'],
        pulumi.decodeString,
      ),
    );
  }
}
