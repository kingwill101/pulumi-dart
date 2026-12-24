// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_page_shield_cookies_list_result.dart';

/// Result data returned by getPageShieldCookiesList.
class const GetPageShieldCookiesListInvokeResult({
  /// The direction used to sort returned cookies.'
  /// Available values: "asc", "desc".
  final String? direction,

  /// Filters the returned cookies that match the specified domain attribute
  final String? domain,

  /// Export the list of cookies as a file, limited to 50000 entries.
  /// Available values: "csv".
  final String? export,

  /// Includes cookies that match one or more URL-encoded hostnames separated by commas.
  final String? hosts,
  final bool? httpOnly,
  final int? maxItems,
  final String? name,
  final String? orderBy,
  final String? page,
  final String? pageUrl,
  final String? path,
  final double? perPage,
  final List<GetPageShieldCookiesListResult>? results,
  final String? sameSite,
  final bool? secure,
  final String? type,
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'domain': ?domain,
      'export': ?export,
      'hosts': ?hosts,
      'httpOnly': ?httpOnly,
      'maxItems': ?maxItems,
      'name': ?name,
      'orderBy': ?orderBy,
      'page': ?page,
      'pageUrl': ?pageUrl,
      'path': ?path,
      'perPage': ?perPage,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPageShieldCookiesListResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sameSite': ?sameSite,
      'secure': ?secure,
      'type': ?type,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      export: pulumi.decodeOptional(map['export'], pulumi.decodeString),
      hosts: pulumi.decodeOptional(map['hosts'], pulumi.decodeString),
      httpOnly: pulumi.decodeOptional(map['httpOnly'], pulumi.decodeBool),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      orderBy: pulumi.decodeOptional(map['orderBy'], pulumi.decodeString),
      page: pulumi.decodeOptional(map['page'], pulumi.decodeString),
      pageUrl: pulumi.decodeOptional(map['pageUrl'], pulumi.decodeString),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      perPage: pulumi.decodeOptional(map['perPage'], pulumi.decodeNumber),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPageShieldCookiesListResult.fromMap,
        ),
      ),
      sameSite: pulumi.decodeOptional(map['sameSite'], pulumi.decodeString),
      secure: pulumi.decodeOptional(map['secure'], pulumi.decodeBool),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
