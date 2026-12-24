// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Export Route Policy either IPv4 or IPv6.
class const ExportRoutePolicyResponse({
  /// ARM resource ID of RoutePolicy.
  final pulumi.Input<String?>? exportIpv4RoutePolicyId,

  /// ARM resource ID of RoutePolicy.
  final pulumi.Input<String?>? exportIpv6RoutePolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportIpv4RoutePolicyId': ?exportIpv4RoutePolicyId,
      'exportIpv6RoutePolicyId': ?exportIpv6RoutePolicyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportIpv4RoutePolicyId: pulumi.decodeOptionalInput(
        map['exportIpv4RoutePolicyId'],
        pulumi.decodeString,
      ),
      exportIpv6RoutePolicyId: pulumi.decodeOptionalInput(
        map['exportIpv6RoutePolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
