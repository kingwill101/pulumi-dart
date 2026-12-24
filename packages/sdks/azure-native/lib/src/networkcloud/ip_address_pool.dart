// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class IpAddressPool {
  /// The list of IP address ranges. Each range can be a either a subnet in CIDR format or an explicit start-end range of IP addresses. For a BGP service load balancer configuration, only CIDR format is supported and excludes /32 (IPv4) and /128 (IPv6) prefixes.
  final pulumi.Input<List<String>> addresses;

  /// The indicator to determine if automatic allocation from the pool should occur.
  final pulumi.Input<dynamic>? autoAssign;

  /// The name used to identify this IP address pool for association with a BGP advertisement.
  final pulumi.Input<String> name;

  /// The indicator to prevent the use of IP addresses ending with .0 and .255 for this pool. Enabling this option will only use IP addresses between .1 and .254 inclusive.
  final pulumi.Input<dynamic>? onlyUseHostIps;

  /// Creates a new [IpAddressPool].
  /// [addresses] The list of IP address ranges. Each range can be a either a subnet in CIDR format or an explicit start-end range of IP addresses. For a BGP service load balancer configuration, only CIDR format is supported and excludes /32 (IPv4) and /128 (IPv6) prefixes.
  /// [autoAssign] The indicator to determine if automatic allocation from the pool should occur.
  /// [name] The name used to identify this IP address pool for association with a BGP advertisement.
  /// [onlyUseHostIps] The indicator to prevent the use of IP addresses ending with .0 and .255 for this pool. Enabling this option will only use IP addresses between .1 and .254 inclusive.
  new({
    required this.addresses,
    pulumi.Input<dynamic>? autoAssign,
    required this.name,
    pulumi.Input<dynamic>? onlyUseHostIps,
  }) : autoAssign = autoAssign ?? pulumi.Input.fromValue('True'),
       onlyUseHostIps = onlyUseHostIps ?? pulumi.Input.fromValue('True');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses': addresses,
      'autoAssign': ?autoAssign,
      'name': name,
      'onlyUseHostIps': ?onlyUseHostIps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addresses: pulumi.decodeInput(
        map['addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoAssign: pulumi.decodeOptionalInput(
        map['autoAssign'],
        (value) => value,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onlyUseHostIps: pulumi.decodeOptionalInput(
        map['onlyUseHostIps'],
        (value) => value,
      ),
    );
  }
}
