// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_list_item.dart';

/// Result data returned by getList.
class const GetListResult({
  /// The Account ID for this resource.
  final String? accountId,

  /// The RFC 3339 timestamp of when the list was created.
  final String? createdOn,

  /// An informative summary of the list.
  final String? description,

  /// The unique ID of the list.
  final String? id,

  /// The items in the list. If set, this overwrites all items in the list. Do not use with `cloudflare.ListItem`.
  final List<GetListItem>? items,

  /// The type of the list. Each type supports specific list items (IP addresses, ASNs, hostnames or redirects).
  /// Available values: "ip", "redirect", "hostname", "asn".
  final String? kind,

  /// The unique ID of the list.
  final String? listId,

  /// The RFC 3339 timestamp of when the list was last modified.
  final String? modifiedOn,

  /// An informative name for the list. Use this name in filter and rule expressions.
  final String? name,

  /// The number of items in the list.
  final double? numItems,

  /// The number of [filters](https://www.terraform.io/api/resources/filters/) referencing the list.
  final double? numReferencingFilters,

  /// A search query to filter returned items. Its meaning depends on the list type: IP addresses must start with the provided string, hostnames and bulk redirects must contain the string, and ASNs must match the string exactly.
  final String? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdOn': ?createdOn,
      'description': ?description,
      'id': ?id,
      'items': ?switch (items) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetListItem, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'kind': ?kind,
      'listId': ?listId,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'numItems': ?numItems,
      'numReferencingFilters': ?numReferencingFilters,
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      items: pulumi.decodeOptional(
        map['items'],
        (value) => pulumi.decodeObjectList(value, GetListItem.fromMap),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      listId: pulumi.decodeOptional(map['listId'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      numItems: pulumi.decodeOptional(map['numItems'], pulumi.decodeNumber),
      numReferencingFilters: pulumi.decodeOptional(
        map['numReferencingFilters'],
        pulumi.decodeNumber,
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
    );
  }
}
