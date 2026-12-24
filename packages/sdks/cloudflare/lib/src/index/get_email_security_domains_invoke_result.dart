// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_security_domains_result.dart';

/// Result data returned by getEmailSecurityDomains.
class const GetEmailSecurityDomainsInvokeResult({
  /// Identifier.
  final String? accountId,

  /// Currently active delivery mode to filter by.
  /// Available values: "DIRECT", "BCC", "JOURNAL", "API", "RETRO_SCAN".
  final String? activeDeliveryMode,

  /// Delivery mode to filter by.
  /// Available values: "DIRECT", "BCC", "JOURNAL", "API", "RETRO_SCAN".
  final String? allowedDeliveryMode,

  /// The sorting direction.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Domain names to filter by.
  final List<String>? domains,

  /// Integration ID to filter by.
  final String? integrationId,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Field to sort by.
  /// Available values: "domain", "createdAt".
  final String? order,

  /// The items returned by the data source
  final List<GetEmailSecurityDomainsResult>? results,

  /// Search term for filtering records. Behavior may change.
  final String? search,

  /// Filters response to domains with the provided status.
  /// Available values: "PENDING", "ACTIVE", "FAILED", "TIMEOUT".
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'activeDeliveryMode': ?activeDeliveryMode,
      'allowedDeliveryMode': ?allowedDeliveryMode,
      'direction': ?direction,
      'domains': ?domains,
      'integrationId': ?integrationId,
      'maxItems': ?maxItems,
      'order': ?order,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEmailSecurityDomainsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'search': ?search,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      activeDeliveryMode: pulumi.decodeOptional(
        map['activeDeliveryMode'],
        pulumi.decodeString,
      ),
      allowedDeliveryMode: pulumi.decodeOptional(
        map['allowedDeliveryMode'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      domains: pulumi.decodeOptional(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      integrationId: pulumi.decodeOptional(
        map['integrationId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEmailSecurityDomainsResult.fromMap,
        ),
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
