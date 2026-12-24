// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPageShieldCookies.
class const GetPageShieldCookiesResult({
  /// Identifier
  final String? cookieId,
  final String? domainAttribute,
  final String? expiresAttribute,
  final String? firstSeenAt,
  final String? host,
  final bool? httpOnlyAttribute,

  /// Identifier
  final String? id,
  final String? lastSeenAt,
  final int? maxAgeAttribute,
  final String? name,
  final List<String>? pageUrls,
  final String? pathAttribute,

  /// Available values: "lax", "strict", "none".
  final String? sameSiteAttribute,
  final bool? secureAttribute,

  /// Available values: "firstParty", "unknown".
  final String? type,

  /// Identifier
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookieId': ?cookieId,
      'domainAttribute': ?domainAttribute,
      'expiresAttribute': ?expiresAttribute,
      'firstSeenAt': ?firstSeenAt,
      'host': ?host,
      'httpOnlyAttribute': ?httpOnlyAttribute,
      'id': ?id,
      'lastSeenAt': ?lastSeenAt,
      'maxAgeAttribute': ?maxAgeAttribute,
      'name': ?name,
      'pageUrls': ?pageUrls,
      'pathAttribute': ?pathAttribute,
      'sameSiteAttribute': ?sameSiteAttribute,
      'secureAttribute': ?secureAttribute,
      'type': ?type,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookieId: pulumi.decodeOptional(map['cookieId'], pulumi.decodeString),
      domainAttribute: pulumi.decodeOptional(
        map['domainAttribute'],
        pulumi.decodeString,
      ),
      expiresAttribute: pulumi.decodeOptional(
        map['expiresAttribute'],
        pulumi.decodeString,
      ),
      firstSeenAt: pulumi.decodeOptional(
        map['firstSeenAt'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      httpOnlyAttribute: pulumi.decodeOptional(
        map['httpOnlyAttribute'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastSeenAt: pulumi.decodeOptional(map['lastSeenAt'], pulumi.decodeString),
      maxAgeAttribute: pulumi.decodeOptional(
        map['maxAgeAttribute'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pageUrls: pulumi.decodeOptional(
        map['pageUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pathAttribute: pulumi.decodeOptional(
        map['pathAttribute'],
        pulumi.decodeString,
      ),
      sameSiteAttribute: pulumi.decodeOptional(
        map['sameSiteAttribute'],
        pulumi.decodeString,
      ),
      secureAttribute: pulumi.decodeOptional(
        map['secureAttribute'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
