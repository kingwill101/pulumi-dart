// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_security_trusted_domains_list_result.dart';

/// Result data returned by getEmailSecurityTrustedDomainsList.
class const GetEmailSecurityTrustedDomainsListInvokeResult({
  /// Identifier.
  final String? accountId,

  /// The sorting direction.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Filter to show only recently registered domains that are trusted to prevent triggering Suspicious or Malicious dispositions.
  final bool? isRecent,

  /// Filter to show only proximity domains (partner or approved domains with similar spelling to connected domains) that prevent Spoof dispositions.
  final bool? isSimilarity,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Field to sort by.
  /// Available values: "pattern", "createdAt".
  final String? order,
  final String? pattern,

  /// The items returned by the data source
  final List<GetEmailSecurityTrustedDomainsListResult>? results,

  /// Search term for filtering records. Behavior may change.
  final String? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'isRecent': ?isRecent,
      'isSimilarity': ?isSimilarity,
      'maxItems': ?maxItems,
      'order': ?order,
      'pattern': ?pattern,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEmailSecurityTrustedDomainsListResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      isRecent: pulumi.decodeOptional(map['isRecent'], pulumi.decodeBool),
      isSimilarity: pulumi.decodeOptional(
        map['isSimilarity'],
        pulumi.decodeBool,
      ),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      pattern: pulumi.decodeOptional(map['pattern'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEmailSecurityTrustedDomainsListResult.fromMap,
        ),
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
    );
  }
}
