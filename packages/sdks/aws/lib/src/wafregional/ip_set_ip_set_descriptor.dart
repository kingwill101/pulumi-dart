// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class IpSetIpSetDescriptor {
  /// Type of the IP address, either `IPV4` or `IPV6`.
  final pulumi.Input<String> type;
  /// CIDR notation of the IP address range from which web requests originate.
  final pulumi.Input<String> value;

  /// Creates a new [IpSetIpSetDescriptor].
  /// [type] Type of the IP address, either `IPV4` or `IPV6`.
  /// [value] CIDR notation of the IP address range from which web requests originate.
  const IpSetIpSetDescriptor({
    required this.type,
    required this.value,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': type,
      'value': value,
    };
  }

  factory IpSetIpSetDescriptor.fromMap(Map<String, dynamic> map) {
    return IpSetIpSetDescriptor(
      type: pulumi.Input.fromValue(map['type'] as String),
      value: pulumi.Input.fromValue(map['value'] as String),
    );
  }
}
