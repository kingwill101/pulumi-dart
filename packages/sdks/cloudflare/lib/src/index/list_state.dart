// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'list_item.dart';

/// Input properties used for looking up and filtering List resources.
class const ListState({
  /// The Account ID for this resource.
  final pulumi.Input<String?>? accountId,

  /// The RFC 3339 timestamp of when the list was created.
  final pulumi.Input<String?>? createdOn,

  /// An informative summary of the list.
  final pulumi.Input<String?>? description,

  /// The items in the list. If set, this overwrites all items in the list. Do not use with `cloudflare.ListItem`.
  final pulumi.Input<List<ListItem>?>? items,

  /// The type of the list. Each type supports specific list items (IP addresses, ASNs, hostnames or redirects).
  /// Available values: "ip", "redirect", "hostname", "asn".
  final pulumi.Input<String?>? kind,

  /// The RFC 3339 timestamp of when the list was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// An informative name for the list. Use this name in filter and rule expressions.
  final pulumi.Input<String?>? name,

  /// The number of items in the list.
  final pulumi.Input<double?>? numItems,

  /// The number of [filters](https://www.terraform.io/api/resources/filters/) referencing the list.
  final pulumi.Input<double?>? numReferencingFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdOn': ?createdOn,
      'description': ?description,
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<ListItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) => pulumi.Input.encodeList<ListItem, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'kind': ?kind,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'numItems': ?numItems,
      'numReferencingFilters': ?numReferencingFilters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeObjectList(value, ListItem.fromMap),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      numItems: pulumi.decodeOptionalInput(
        map['numItems'],
        pulumi.decodeNumber,
      ),
      numReferencingFilters: pulumi.decodeOptionalInput(
        map['numReferencingFilters'],
        pulumi.decodeNumber,
      ),
    );
  }
}
