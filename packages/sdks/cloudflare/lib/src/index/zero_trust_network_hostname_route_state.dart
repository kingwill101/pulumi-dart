// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustNetworkHostnameRoute resources.
class const ZeroTrustNetworkHostnameRouteState({
  /// Cloudflare account ID
  final pulumi.Input<String?>? accountId,

  /// An optional description of the hostname route.
  final pulumi.Input<String?>? comment,

  /// Timestamp of when the resource was created.
  final pulumi.Input<String?>? createdAt,

  /// Timestamp of when the resource was deleted. If `null`, the resource has not been deleted.
  final pulumi.Input<String?>? deletedAt,

  /// The hostname of the route.
  final pulumi.Input<String?>? hostname,

  /// The type of tunnel.
  /// Available values: "cfd*tunnel", "warp*connector", "warp", "magic", "ipSec", "gre", "cni".
  final pulumi.Input<String?>? tunType,

  /// UUID of the tunnel.
  final pulumi.Input<String?>? tunnelId,

  /// A user-friendly name for a tunnel.
  final pulumi.Input<String?>? tunnelName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'comment': ?comment,
      'createdAt': ?createdAt,
      'deletedAt': ?deletedAt,
      'hostname': ?hostname,
      'tunType': ?tunType,
      'tunnelId': ?tunnelId,
      'tunnelName': ?tunnelName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      deletedAt: pulumi.decodeOptionalInput(
        map['deletedAt'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      tunType: pulumi.decodeOptionalInput(map['tunType'], pulumi.decodeString),
      tunnelId: pulumi.decodeOptionalInput(
        map['tunnelId'],
        pulumi.decodeString,
      ),
      tunnelName: pulumi.decodeOptionalInput(
        map['tunnelName'],
        pulumi.decodeString,
      ),
    );
  }
}
