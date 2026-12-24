// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_domain_acls_result.dart';

/// Result data returned by getZeroTrustCwsDomainAcls.
class const GetZeroTrustCwsDomainAclsInvokeResult({
  /// Cloudflare account ID (32-character hexadecimal string)
  final String? accountId,

  /// Filter to domain ACLs attached to this deployment
  final String? deploymentId,

  /// Sort direction (default: asc)
  /// Available values: "asc", "desc".
  final String? direction,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Filter by domain ACL name (case-insensitive substring match)
  final String? name,

  /// Field to order results by (default: created*at)
  /// Available values: "name", "created*at", "updatedAt".
  final String? order,

  /// The items returned by the data source
  final List<GetZeroTrustCwsDomainAclsResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'deploymentId': ?deploymentId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'name': ?name,
      'order': ?order,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustCwsDomainAclsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      deploymentId: pulumi.decodeOptional(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustCwsDomainAclsResult.fromMap,
        ),
      ),
    );
  }
}
