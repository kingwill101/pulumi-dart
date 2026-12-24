// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_security_trusted_domains_filter.dart';

/// Result data returned by getEmailSecurityTrustedDomains.
class const GetEmailSecurityTrustedDomainsResult({
  /// Identifier.
  final String? accountId,
  final String? comments,
  final String? createdAt,
  final GetEmailSecurityTrustedDomainsFilter? filter,

  /// Trusted domain identifier
  final String? id,

  /// Select to prevent recently registered domains from triggering a Suspicious or Malicious disposition.
  final bool? isRecent,

  /// Whether `pattern` is a regular expression instead of a literal domain.
  final bool? isRegex,

  /// Select for partner or other approved domains that have similar spelling to your connected domains. Prevents listed domains from triggering a Spoof disposition.
  final bool? isSimilarity,

  /// Deprecated, use `modifiedAt` instead. End of life: November 1, 2026.
  final String? lastModified,
  final String? modifiedAt,

  /// The domain pattern to trust, e.g. `example.com`.
  final String? pattern,

  /// Trusted domain identifier
  final String? trustedDomainId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'comments': ?comments,
      'createdAt': ?createdAt,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'isRecent': ?isRecent,
      'isRegex': ?isRegex,
      'isSimilarity': ?isSimilarity,
      'lastModified': ?lastModified,
      'modifiedAt': ?modifiedAt,
      'pattern': ?pattern,
      'trustedDomainId': ?trustedDomainId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      comments: pulumi.decodeOptional(map['comments'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetEmailSecurityTrustedDomainsFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isRecent: pulumi.decodeOptional(map['isRecent'], pulumi.decodeBool),
      isRegex: pulumi.decodeOptional(map['isRegex'], pulumi.decodeBool),
      isSimilarity: pulumi.decodeOptional(
        map['isSimilarity'],
        pulumi.decodeBool,
      ),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      pattern: pulumi.decodeOptional(map['pattern'], pulumi.decodeString),
      trustedDomainId: pulumi.decodeOptional(
        map['trustedDomainId'],
        pulumi.decodeString,
      ),
    );
  }
}
