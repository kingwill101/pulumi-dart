// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_page_shield_cookies_list_get_page_shield_cookies_list_args_doc}
/// Arguments for getPageShieldCookiesList.
/// {@endtemplate}
/// {@macro pulumi_index_get_page_shield_cookies_list_get_page_shield_cookies_list_args_doc}
class const GetPageShieldCookiesListArgs({
  /// The direction used to sort returned cookies.'
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Filters the returned cookies that match the specified domain attribute
  final pulumi.Input<String?>? domain,

  /// Export the list of cookies as a file, limited to 50000 entries.
  /// Available values: "csv".
  final pulumi.Input<String?>? export,

  /// Includes cookies that match one or more URL-encoded hostnames separated by commas.
  final pulumi.Input<String?>? hosts,
  final pulumi.Input<bool?>? httpOnly,
  final pulumi.Input<int?>? maxItems,
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? orderBy,
  final pulumi.Input<String?>? page,
  final pulumi.Input<String?>? pageUrl,
  final pulumi.Input<String?>? path,
  final pulumi.Input<double?>? perPage,
  final pulumi.Input<String?>? sameSite,
  final pulumi.Input<bool?>? secure,
  final pulumi.Input<String?>? type,
  final pulumi.Input<String?>? zoneId,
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
      'sameSite': ?sameSite,
      'secure': ?secure,
      'type': ?type,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      export: pulumi.decodeOptionalInput(map['export'], pulumi.decodeString),
      hosts: pulumi.decodeOptionalInput(map['hosts'], pulumi.decodeString),
      httpOnly: pulumi.decodeOptionalInput(map['httpOnly'], pulumi.decodeBool),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orderBy: pulumi.decodeOptionalInput(map['orderBy'], pulumi.decodeString),
      page: pulumi.decodeOptionalInput(map['page'], pulumi.decodeString),
      pageUrl: pulumi.decodeOptionalInput(map['pageUrl'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      perPage: pulumi.decodeOptionalInput(map['perPage'], pulumi.decodeNumber),
      sameSite: pulumi.decodeOptionalInput(
        map['sameSite'],
        pulumi.decodeString,
      ),
      secure: pulumi.decodeOptionalInput(map['secure'], pulumi.decodeBool),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
