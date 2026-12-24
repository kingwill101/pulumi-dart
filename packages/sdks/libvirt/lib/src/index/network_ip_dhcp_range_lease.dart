// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkIpDhcpRangeLease({
  /// Configures the expiration time of the DHCP lease for a host.
  required final pulumi.Input<double> expiry,

  /// Sets the unit of time for the lease expiry, such as seconds or minutes.
  final pulumi.Input<String?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expiry': expiry, 'unit': ?unit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expiry: pulumi.decodeInput(map['expiry'], pulumi.decodeNumber),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
    );
  }
}
