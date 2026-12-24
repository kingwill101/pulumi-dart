// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_page_shield_connections_list_result.dart';

/// Result data returned by getPageShieldConnectionsList.
class const GetPageShieldConnectionsListInvokeResult({
  /// The direction used to sort returned connections.
  /// Available values: "asc", "desc".
  final String? direction,

  /// When true, excludes connections seen in a `/cdn-cgi` path from the returned connections. The default value is true.
  final bool? excludeCdnCgi,

  /// Excludes connections whose URL contains one of the URL-encoded URLs separated by commas.
  final String? excludeUrls,

  /// Export the list of connections as a file, limited to 50000 entries.
  /// Available values: "csv".
  final String? export,

  /// Includes connections that match one or more URL-encoded hostnames separated by commas.
  final String? hosts,
  final int? maxItems,
  final String? orderBy,
  final String? page,
  final String? pageUrl,
  final double? perPage,
  final bool? prioritizeMalicious,
  final List<GetPageShieldConnectionsListResult>? results,
  final String? status,
  final String? urls,
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'excludeCdnCgi': ?excludeCdnCgi,
      'excludeUrls': ?excludeUrls,
      'export': ?export,
      'hosts': ?hosts,
      'maxItems': ?maxItems,
      'orderBy': ?orderBy,
      'page': ?page,
      'pageUrl': ?pageUrl,
      'perPage': ?perPage,
      'prioritizeMalicious': ?prioritizeMalicious,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPageShieldConnectionsListResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'urls': ?urls,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      excludeCdnCgi: pulumi.decodeOptional(
        map['excludeCdnCgi'],
        pulumi.decodeBool,
      ),
      excludeUrls: pulumi.decodeOptional(
        map['excludeUrls'],
        pulumi.decodeString,
      ),
      export: pulumi.decodeOptional(map['export'], pulumi.decodeString),
      hosts: pulumi.decodeOptional(map['hosts'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      orderBy: pulumi.decodeOptional(map['orderBy'], pulumi.decodeString),
      page: pulumi.decodeOptional(map['page'], pulumi.decodeString),
      pageUrl: pulumi.decodeOptional(map['pageUrl'], pulumi.decodeString),
      perPage: pulumi.decodeOptional(map['perPage'], pulumi.decodeNumber),
      prioritizeMalicious: pulumi.decodeOptional(
        map['prioritizeMalicious'],
        pulumi.decodeBool,
      ),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPageShieldConnectionsListResult.fromMap,
        ),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      urls: pulumi.decodeOptional(map['urls'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
