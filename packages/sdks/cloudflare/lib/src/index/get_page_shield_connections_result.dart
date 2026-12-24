// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPageShieldConnections.
class const GetPageShieldConnectionsResult({
  final String? addedAt,

  /// Identifier
  final String? connectionId,
  final bool? domainReportedMalicious,
  final String? firstPageUrl,
  final String? firstSeenAt,
  final String? host,

  /// Identifier
  final String? id,
  final String? lastSeenAt,
  final List<String>? maliciousDomainCategories,
  final List<String>? maliciousUrlCategories,
  final List<String>? pageUrls,
  final String? url,
  final bool? urlContainsCdnCgiPath,
  final bool? urlReportedMalicious,

  /// Identifier
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addedAt': ?addedAt,
      'connectionId': ?connectionId,
      'domainReportedMalicious': ?domainReportedMalicious,
      'firstPageUrl': ?firstPageUrl,
      'firstSeenAt': ?firstSeenAt,
      'host': ?host,
      'id': ?id,
      'lastSeenAt': ?lastSeenAt,
      'maliciousDomainCategories': ?maliciousDomainCategories,
      'maliciousUrlCategories': ?maliciousUrlCategories,
      'pageUrls': ?pageUrls,
      'url': ?url,
      'urlContainsCdnCgiPath': ?urlContainsCdnCgiPath,
      'urlReportedMalicious': ?urlReportedMalicious,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addedAt: pulumi.decodeOptional(map['addedAt'], pulumi.decodeString),
      connectionId: pulumi.decodeOptional(
        map['connectionId'],
        pulumi.decodeString,
      ),
      domainReportedMalicious: pulumi.decodeOptional(
        map['domainReportedMalicious'],
        pulumi.decodeBool,
      ),
      firstPageUrl: pulumi.decodeOptional(
        map['firstPageUrl'],
        pulumi.decodeString,
      ),
      firstSeenAt: pulumi.decodeOptional(
        map['firstSeenAt'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastSeenAt: pulumi.decodeOptional(map['lastSeenAt'], pulumi.decodeString),
      maliciousDomainCategories: pulumi.decodeOptional(
        map['maliciousDomainCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maliciousUrlCategories: pulumi.decodeOptional(
        map['maliciousUrlCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pageUrls: pulumi.decodeOptional(
        map['pageUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
      urlContainsCdnCgiPath: pulumi.decodeOptional(
        map['urlContainsCdnCgiPath'],
        pulumi.decodeBool,
      ),
      urlReportedMalicious: pulumi.decodeOptional(
        map['urlReportedMalicious'],
        pulumi.decodeBool,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
