// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_network_hostname_route_zero_trust_network_hostname_route_args_doc}
/// The set of arguments for ZeroTrustNetworkHostnameRoute.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_network_hostname_route_zero_trust_network_hostname_route_args_doc}
class const ZeroTrustNetworkHostnameRouteArgs({
  /// Cloudflare account ID
  required final pulumi.Input<String> accountId,

  /// An optional description of the hostname route.
  final pulumi.Input<String?>? comment,

  /// The hostname of the route.
  final pulumi.Input<String?>? hostname,

  /// UUID of the tunnel.
  final pulumi.Input<String?>? tunnelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'comment': ?comment,
      'hostname': ?hostname,
      'tunnelId': ?tunnelId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      tunnelId: pulumi.decodeOptionalInput(
        map['tunnelId'],
        pulumi.decodeString,
      ),
    );
  }
}
