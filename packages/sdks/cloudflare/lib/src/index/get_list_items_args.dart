// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_list_items_get_list_items_args_doc}
/// Arguments for getListItems.
/// {@endtemplate}
/// {@macro pulumi_index_get_list_items_get_list_items_args_doc}
class const GetListItemsArgs({
  /// The Account ID for this resource.
  final pulumi.Input<String?>? accountId,

  /// The unique ID of the list.
  required final pulumi.Input<String> listId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Amount of results to include in each paginated response. A non-negative 32 bit integer.
  final pulumi.Input<int?>? perPage,

  /// A search query to filter returned items. Its meaning depends on the list type: IP addresses must start with the provided string, hostnames and bulk redirects must contain the string, and ASNs must match the string exactly.
  final pulumi.Input<String?>? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'listId': listId,
      'maxItems': ?maxItems,
      'perPage': ?perPage,
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      listId: pulumi.decodeInput(map['listId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      perPage: pulumi.decodeOptionalInput(map['perPage'], pulumi.decodeInt),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
    );
  }
}
