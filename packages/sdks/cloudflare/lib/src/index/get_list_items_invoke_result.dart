// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_list_items_result.dart';

/// Result data returned by getListItems.
class const GetListItemsInvokeResult({
  /// The Account ID for this resource.
  final String? accountId,

  /// The unique ID of the list.
  final String? listId,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Amount of results to include in each paginated response. A non-negative 32 bit integer.
  final int? perPage,

  /// The items returned by the data source
  final List<GetListItemsResult>? results,

  /// A search query to filter returned items. Its meaning depends on the list type: IP addresses must start with the provided string, hostnames and bulk redirects must contain the string, and ASNs must match the string exactly.
  final String? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'listId': ?listId,
      'maxItems': ?maxItems,
      'perPage': ?perPage,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetListItemsResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      listId: pulumi.decodeOptional(map['listId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      perPage: pulumi.decodeOptional(map['perPage'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(value, GetListItemsResult.fromMap),
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
    );
  }
}
