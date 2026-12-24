// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_reserved_ipv6_get_reserved_ipv6_args_doc}
/// Arguments for getReservedIpv6.
/// {@endtemplate}
/// {@macro pulumi_index_get_reserved_ipv6_get_reserved_ipv6_args_doc}
class const GetReservedIpv6Args({
  /// The allocated IPv6 address of the specific reserved IPv6 to retrieve.
  required final pulumi.Input<String> ip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ip': ip};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(ip: pulumi.decodeInput(map['ip'], pulumi.decodeString));
  }
}
