// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_page_shield_scripts_version.dart';

/// Result data returned by getPageShieldScripts.
class const GetPageShieldScriptsResult({
  final String? addedAt,

  /// The cryptomining score of the JavaScript content.
  final int? cryptominingScore,

  /// The dataflow score of the JavaScript content. This field has been deprecated in favour of js*integrity*score.
  final int? dataflowScore,
  final bool? domainReportedMalicious,

  /// The timestamp of when the script was last fetched.
  final String? fetchedAt,
  final String? firstPageUrl,
  final String? firstSeenAt,

  /// The computed hash of the analyzed script.
  final String? hash,
  final String? host,

  /// Identifier
  final String? id,

  /// The integrity score of the JavaScript content.
  final int? jsIntegrityScore,
  final String? lastSeenAt,

  /// The magecart score of the JavaScript content.
  final int? magecartScore,
  final List<String>? maliciousDomainCategories,
  final List<String>? maliciousUrlCategories,

  /// The malware score of the JavaScript content.
  final int? malwareScore,

  /// The obfuscation score of the JavaScript content. This field has been deprecated in favour of js*integrity*score.
  final int? obfuscationScore,
  final List<String>? pageUrls,

  /// Identifier
  final String? scriptId,
  final String? url,
  final bool? urlContainsCdnCgiPath,
  final bool? urlReportedMalicious,
  final List<GetPageShieldScriptsVersion>? versions,

  /// Identifier
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addedAt': ?addedAt,
      'cryptominingScore': ?cryptominingScore,
      'dataflowScore': ?dataflowScore,
      'domainReportedMalicious': ?domainReportedMalicious,
      'fetchedAt': ?fetchedAt,
      'firstPageUrl': ?firstPageUrl,
      'firstSeenAt': ?firstSeenAt,
      'hash': ?hash,
      'host': ?host,
      'id': ?id,
      'jsIntegrityScore': ?jsIntegrityScore,
      'lastSeenAt': ?lastSeenAt,
      'magecartScore': ?magecartScore,
      'maliciousDomainCategories': ?maliciousDomainCategories,
      'maliciousUrlCategories': ?maliciousUrlCategories,
      'malwareScore': ?malwareScore,
      'obfuscationScore': ?obfuscationScore,
      'pageUrls': ?pageUrls,
      'scriptId': ?scriptId,
      'url': ?url,
      'urlContainsCdnCgiPath': ?urlContainsCdnCgiPath,
      'urlReportedMalicious': ?urlReportedMalicious,
      'versions': ?switch (versions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPageShieldScriptsVersion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addedAt: pulumi.decodeOptional(map['addedAt'], pulumi.decodeString),
      cryptominingScore: pulumi.decodeOptional(
        map['cryptominingScore'],
        pulumi.decodeInt,
      ),
      dataflowScore: pulumi.decodeOptional(
        map['dataflowScore'],
        pulumi.decodeInt,
      ),
      domainReportedMalicious: pulumi.decodeOptional(
        map['domainReportedMalicious'],
        pulumi.decodeBool,
      ),
      fetchedAt: pulumi.decodeOptional(map['fetchedAt'], pulumi.decodeString),
      firstPageUrl: pulumi.decodeOptional(
        map['firstPageUrl'],
        pulumi.decodeString,
      ),
      firstSeenAt: pulumi.decodeOptional(
        map['firstSeenAt'],
        pulumi.decodeString,
      ),
      hash: pulumi.decodeOptional(map['hash'], pulumi.decodeString),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jsIntegrityScore: pulumi.decodeOptional(
        map['jsIntegrityScore'],
        pulumi.decodeInt,
      ),
      lastSeenAt: pulumi.decodeOptional(map['lastSeenAt'], pulumi.decodeString),
      magecartScore: pulumi.decodeOptional(
        map['magecartScore'],
        pulumi.decodeInt,
      ),
      maliciousDomainCategories: pulumi.decodeOptional(
        map['maliciousDomainCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maliciousUrlCategories: pulumi.decodeOptional(
        map['maliciousUrlCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      malwareScore: pulumi.decodeOptional(
        map['malwareScore'],
        pulumi.decodeInt,
      ),
      obfuscationScore: pulumi.decodeOptional(
        map['obfuscationScore'],
        pulumi.decodeInt,
      ),
      pageUrls: pulumi.decodeOptional(
        map['pageUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scriptId: pulumi.decodeOptional(map['scriptId'], pulumi.decodeString),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
      urlContainsCdnCgiPath: pulumi.decodeOptional(
        map['urlContainsCdnCgiPath'],
        pulumi.decodeBool,
      ),
      urlReportedMalicious: pulumi.decodeOptional(
        map['urlReportedMalicious'],
        pulumi.decodeBool,
      ),
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) =>
            pulumi.decodeObjectList(value, GetPageShieldScriptsVersion.fromMap),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
