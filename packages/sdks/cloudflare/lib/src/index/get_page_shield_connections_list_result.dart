// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPageShieldConnectionsListResult({
  required final pulumi.Input<String> addedAt,
  required final pulumi.Input<bool> domainReportedMalicious,
  required final pulumi.Input<String> firstPageUrl,
  required final pulumi.Input<String> firstSeenAt,
  required final pulumi.Input<String> host,

  /// Identifier
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> lastSeenAt,
  required final pulumi.Input<List<String>> maliciousDomainCategories,
  required final pulumi.Input<List<String>> maliciousUrlCategories,
  required final pulumi.Input<List<String>> pageUrls,
  required final pulumi.Input<String> url,
  required final pulumi.Input<bool> urlContainsCdnCgiPath,
  required final pulumi.Input<bool> urlReportedMalicious,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addedAt': addedAt,
      'domainReportedMalicious': domainReportedMalicious,
      'firstPageUrl': firstPageUrl,
      'firstSeenAt': firstSeenAt,
      'host': host,
      'id': id,
      'lastSeenAt': lastSeenAt,
      'maliciousDomainCategories': maliciousDomainCategories,
      'maliciousUrlCategories': maliciousUrlCategories,
      'pageUrls': pageUrls,
      'url': url,
      'urlContainsCdnCgiPath': urlContainsCdnCgiPath,
      'urlReportedMalicious': urlReportedMalicious,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addedAt: pulumi.decodeInput(map['addedAt'], pulumi.decodeString),
      domainReportedMalicious: pulumi.decodeInput(
        map['domainReportedMalicious'],
        pulumi.decodeBool,
      ),
      firstPageUrl: pulumi.decodeInput(
        map['firstPageUrl'],
        pulumi.decodeString,
      ),
      firstSeenAt: pulumi.decodeInput(map['firstSeenAt'], pulumi.decodeString),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastSeenAt: pulumi.decodeInput(map['lastSeenAt'], pulumi.decodeString),
      maliciousDomainCategories: pulumi.decodeInput(
        map['maliciousDomainCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maliciousUrlCategories: pulumi.decodeInput(
        map['maliciousUrlCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pageUrls: pulumi.decodeInput(
        map['pageUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
      urlContainsCdnCgiPath: pulumi.decodeInput(
        map['urlContainsCdnCgiPath'],
        pulumi.decodeBool,
      ),
      urlReportedMalicious: pulumi.decodeInput(
        map['urlReportedMalicious'],
        pulumi.decodeBool,
      ),
    );
  }
}
