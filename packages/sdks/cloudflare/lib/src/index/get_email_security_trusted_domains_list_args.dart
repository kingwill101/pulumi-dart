// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_email_security_trusted_domains_list_get_email_security_trusted_domains_list_args_doc}
/// Arguments for getEmailSecurityTrustedDomainsList.
/// {@endtemplate}
/// {@macro pulumi_index_get_email_security_trusted_domains_list_get_email_security_trusted_domains_list_args_doc}
class const GetEmailSecurityTrustedDomainsListArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// The sorting direction.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Filter to show only recently registered domains that are trusted to prevent triggering Suspicious or Malicious dispositions.
  final pulumi.Input<bool?>? isRecent,

  /// Filter to show only proximity domains (partner or approved domains with similar spelling to connected domains) that prevent Spoof dispositions.
  final pulumi.Input<bool?>? isSimilarity,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Field to sort by.
  /// Available values: "pattern", "createdAt".
  final pulumi.Input<String?>? order,
  final pulumi.Input<String?>? pattern,

  /// Search term for filtering records. Behavior may change.
  final pulumi.Input<String?>? search,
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
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      isRecent: pulumi.decodeOptionalInput(map['isRecent'], pulumi.decodeBool),
      isSimilarity: pulumi.decodeOptionalInput(
        map['isSimilarity'],
        pulumi.decodeBool,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      pattern: pulumi.decodeOptionalInput(map['pattern'], pulumi.decodeString),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
    );
  }
}
