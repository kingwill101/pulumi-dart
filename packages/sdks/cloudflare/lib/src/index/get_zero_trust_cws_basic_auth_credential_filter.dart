// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCwsBasicAuthCredentialFilter({
  /// Filter to credentials attached to this deployment
  final pulumi.Input<String?>? deploymentId,

  /// Sort direction (default: asc)
  /// Available values: "asc", "desc".
  required final pulumi.Input<String> direction,

  /// Field to order results by (default: created*at)
  /// Available values: "username", "created*at", "updatedAt".
  required final pulumi.Input<String> order,

  /// Filter by username (case-insensitive substring match)
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentId': ?deploymentId,
      'direction': direction,
      'order': order,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
