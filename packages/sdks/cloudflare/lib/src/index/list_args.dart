// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'list_item.dart';

/// {@template pulumi_index_list_list_args_doc}
/// The set of arguments for List.
/// {@endtemplate}
/// {@macro pulumi_index_list_list_args_doc}
class const ListArgs({
  /// The Account ID for this resource.
  required final pulumi.Input<String> accountId,

  /// An informative summary of the list.
  final pulumi.Input<String?>? description,

  /// The items in the list. If set, this overwrites all items in the list. Do not use with `cloudflare.ListItem`.
  final pulumi.Input<List<ListItem>?>? items,

  /// The type of the list. Each type supports specific list items (IP addresses, ASNs, hostnames or redirects).
  /// Available values: "ip", "redirect", "hostname", "asn".
  required final pulumi.Input<String> kind,

  /// An informative name for the list. Use this name in filter and rule expressions.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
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
      'kind': kind,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeObjectList(value, ListItem.fromMap),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
