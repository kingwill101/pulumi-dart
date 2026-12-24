// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_instances_result.dart';

/// Result data returned by getAiSearchInstances.
class const GetAiSearchInstancesInvokeResult({
  final String? accountId,

  /// Return only instances with this exact Search for Agents hostname (case-insensitive).
  final String? hostname,

  /// Max items to fetch, default: 1000
  final int? maxItems,
  final String? namespace,

  /// Field to order results by.
  /// Available values: "createdAt".
  final String? orderBy,

  /// Order direction.
  /// Available values: "asc", "desc".
  final String? orderByDirection,

  /// The items returned by the data source
  final List<GetAiSearchInstancesResult>? results,

  /// Filter instances whose id contains this string (case-insensitive).
  final String? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'hostname': ?hostname,
      'maxItems': ?maxItems,
      'namespace': ?namespace,
      'orderBy': ?orderBy,
      'orderByDirection': ?orderByDirection,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAiSearchInstancesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      namespace: pulumi.decodeOptional(map['namespace'], pulumi.decodeString),
      orderBy: pulumi.decodeOptional(map['orderBy'], pulumi.decodeString),
      orderByDirection: pulumi.decodeOptional(
        map['orderByDirection'],
        pulumi.decodeString,
      ),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetAiSearchInstancesResult.fromMap),
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
    );
  }
}
