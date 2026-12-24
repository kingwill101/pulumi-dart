// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Import Route Policy either IPv4 or IPv6.
class const ImportRoutePolicyResponse({
  /// ARM resource ID of RoutePolicy.
  final pulumi.Input<String?>? importIpv4RoutePolicyId,

  /// ARM resource ID of RoutePolicy.
  final pulumi.Input<String?>? importIpv6RoutePolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'importIpv4RoutePolicyId': ?importIpv4RoutePolicyId,
      'importIpv6RoutePolicyId': ?importIpv6RoutePolicyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      importIpv4RoutePolicyId: pulumi.decodeOptionalInput(
        map['importIpv4RoutePolicyId'],
        pulumi.decodeString,
      ),
      importIpv6RoutePolicyId: pulumi.decodeOptionalInput(
        map['importIpv6RoutePolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
