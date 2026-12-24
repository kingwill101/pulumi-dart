// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_domain_acl_entry.dart';
import 'get_zero_trust_cws_domain_acl_filter.dart';

/// Result data returned by getZeroTrustCwsDomainAcl.
class const GetZeroTrustCwsDomainAclResult({
  /// Cloudflare account ID (32-character hexadecimal string)
  final String? accountId,
  final String? createdAt,

  /// Action applied when no entry matches the request domain
  /// Available values: "ALLOW", "BLOCK".
  final String? defaultAction,

  /// ID of the domain ACL to retrieve
  final String? domainAclId,

  /// Per-domain action overrides. Each domain appears at most once.
  final List<GetZeroTrustCwsDomainAclEntry>? entries,
  final GetZeroTrustCwsDomainAclFilter? filter,

  /// ID of the domain ACL to retrieve
  final String? id,

  /// Human-readable name; unique per account
  final String? name,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'defaultAction': ?defaultAction,
      'domainAclId': ?domainAclId,
      'entries': ?switch (entries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustCwsDomainAclEntry,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filter': ?filter?.toMap(),
      'id': ?id,
      'name': ?name,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      defaultAction: pulumi.decodeOptional(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      domainAclId: pulumi.decodeOptional(
        map['domainAclId'],
        pulumi.decodeString,
      ),
      entries: pulumi.decodeOptional(
        map['entries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustCwsDomainAclEntry.fromMap,
        ),
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustCwsDomainAclFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
