// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Import Route Policy Configuration.
class const ImportRoutePolicyInformationResponse({
  /// Import IPv4 Route Policy Id.
  final pulumi.Input<String?>? importIpv4RoutePolicyId,

  /// Import IPv6 Route Policy Id.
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
