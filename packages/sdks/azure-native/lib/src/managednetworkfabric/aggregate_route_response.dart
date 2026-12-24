// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// aggregateIpv4Route model.
class const AggregateRouteResponse({
  /// IPv4 Prefix of the aggregate Ipv4Route.
  required final pulumi.Input<String> prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'prefix': prefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString));
  }
}
