// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCustomRoutingAcceleratorIpSet({
  /// List of IP addresses in the IP address set.
  required final pulumi.Input<List<String>> ipAddresses,

  /// Type of IP addresses included in this IP set.
  required final pulumi.Input<String> ipFamily,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipAddresses': ipAddresses, 'ipFamily': ipFamily};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddresses: pulumi.decodeInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipFamily: pulumi.decodeInput(map['ipFamily'], pulumi.decodeString),
    );
  }
}
