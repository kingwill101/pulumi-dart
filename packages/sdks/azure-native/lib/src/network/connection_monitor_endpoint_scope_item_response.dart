// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the connection monitor endpoint scope item.
class const ConnectionMonitorEndpointScopeItemResponse({
  /// The address of the endpoint item. Supported types are IPv4/IPv6 subnet mask or IPv4/IPv6 IP address.
  final pulumi.Input<String?>? address,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'address': ?address};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
    );
  }
}
