// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_namespaces_result.dart';

/// Result data returned by getAiSearchNamespaces.
class const GetAiSearchNamespacesInvokeResult({
  final String? accountId,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetAiSearchNamespacesResult>? results,

  /// Filter namespaces whose name or description contains this string (case-insensitive).
  final String? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAiSearchNamespacesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetAiSearchNamespacesResult.fromMap),
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
    );
  }
}
