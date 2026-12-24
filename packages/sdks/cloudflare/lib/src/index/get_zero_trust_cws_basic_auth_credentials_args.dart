// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_cws_basic_auth_credentials_get_zero_trust_cws_basic_auth_credentials_args_doc}
/// Arguments for getZeroTrustCwsBasicAuthCredentials.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_cws_basic_auth_credentials_get_zero_trust_cws_basic_auth_credentials_args_doc}
class const GetZeroTrustCwsBasicAuthCredentialsArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// Filter to credentials attached to this deployment
  final pulumi.Input<String?>? deploymentId,

  /// Sort direction (default: asc)
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Field to order results by (default: created*at)
  /// Available values: "username", "created*at", "updatedAt".
  final pulumi.Input<String?>? order,

  /// Filter by username (case-insensitive substring match)
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'deploymentId': ?deploymentId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'order': ?order,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
