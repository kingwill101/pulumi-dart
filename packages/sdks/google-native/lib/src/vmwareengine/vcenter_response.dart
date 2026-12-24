// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details about a vCenter Server management appliance.
class const VcenterResponse({
  /// Fully qualified domain name of the appliance.
  required final pulumi.Input<String> fqdn,

  /// Internal IP address of the appliance.
  required final pulumi.Input<String> internalIp,

  /// The state of the appliance.
  required final pulumi.Input<String> state,

  /// Version of the appliance.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdn': fqdn,
      'internalIp': internalIp,
      'state': state,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      internalIp: pulumi.decodeInput(map['internalIp'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
