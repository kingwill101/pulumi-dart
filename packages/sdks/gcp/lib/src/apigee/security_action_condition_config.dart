// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityActionConditionConfig({
  /// A list of accessTokens. Limit 1000 per action.
  final pulumi.Input<List<String>?>? accessTokens,

  /// A list of API keys. Limit 1000 per action.
  final pulumi.Input<List<String>?>? apiKeys,

  /// A list of API Products. Limit 1000 per action.
  final pulumi.Input<List<String>?>? apiProducts,

  /// A list of ASN numbers to act on, e.g. 23. https://en.wikipedia.org/wiki/Autonomous_system_(Internet)
  /// This uses int64 instead of uint32 because of https://linter.aip.dev/141/forbidden-types.
  final pulumi.Input<List<String>?>? asns,

  /// A list of Bot Reasons. Current options: Flooder, Brute Guessor, Static Content Scraper,
  /// OAuth Abuser, Robot Abuser, TorListRule, Advanced Anomaly Detection, Advanced API Scraper,
  /// Search Engine Crawlers, Public Clouds, Public Cloud AWS, Public Cloud Azure, and Public Cloud Google.
  final pulumi.Input<List<String>?>? botReasons,

  /// A list of developer apps. Limit 1000 per action.
  final pulumi.Input<List<String>?>? developerApps,

  /// A list of developers. Limit 1000 per action.
  final pulumi.Input<List<String>?>? developers,

  /// Act only on particular HTTP methods. E.g. A read-only API can block POST/PUT/DELETE methods.
  /// Accepted values are: GET, HEAD, POST, PUT, DELETE, CONNECT, OPTIONS, TRACE and PATCH.
  final pulumi.Input<List<String>?>? httpMethods,

  /// A list of IP addresses. This could be either IPv4 or IPv6. Limited to 100 per action.
  final pulumi.Input<List<String>?>? ipAddressRanges,

  /// A list of countries/region codes to act on, e.g. US. This follows https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2.
  final pulumi.Input<List<String>?>? regionCodes,

  /// A list of user agents to deny. We look for exact matches. Limit 50 per action.
  final pulumi.Input<List<String>?>? userAgents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTokens': ?accessTokens,
      'apiKeys': ?apiKeys,
      'apiProducts': ?apiProducts,
      'asns': ?asns,
      'botReasons': ?botReasons,
      'developerApps': ?developerApps,
      'developers': ?developers,
      'httpMethods': ?httpMethods,
      'ipAddressRanges': ?ipAddressRanges,
      'regionCodes': ?regionCodes,
      'userAgents': ?userAgents,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTokens: pulumi.decodeOptionalInput(
        map['accessTokens'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      apiKeys: pulumi.decodeOptionalInput(
        map['apiKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      apiProducts: pulumi.decodeOptionalInput(
        map['apiProducts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      asns: pulumi.decodeOptionalInput(
        map['asns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      botReasons: pulumi.decodeOptionalInput(
        map['botReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      developerApps: pulumi.decodeOptionalInput(
        map['developerApps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      developers: pulumi.decodeOptionalInput(
        map['developers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      httpMethods: pulumi.decodeOptionalInput(
        map['httpMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAddressRanges: pulumi.decodeOptionalInput(
        map['ipAddressRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      regionCodes: pulumi.decodeOptionalInput(
        map['regionCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userAgents: pulumi.decodeOptionalInput(
        map['userAgents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
