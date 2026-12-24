// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_lists_result_item.dart';

class const GetZeroTrustListsResult({
  required final pulumi.Input<String> createdAt,

  /// Provide the list description.
  required final pulumi.Input<String> description,

  /// Identify the API resource with a UUID.
  required final pulumi.Input<String> id,

  /// Provide the list items.
  required final pulumi.Input<List<GetZeroTrustListsResultItem>> items,

  /// Indicate the number of items in the list.
  required final pulumi.Input<double> listCount,

  /// Specify the list name.
  required final pulumi.Input<String> name,

  /// Specify the list type.
  /// Available values: "SERIAL", "URL", "DOMAIN", "EMAIL", "IP", "CATEGORY", "LOCATION", "DEVICE", "AAGUID".
  required final pulumi.Input<String> type,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'description': description,
      'id': id,
      'items':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustListsResultItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustListsResultItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'listCount': listCount,
      'name': name,
      'type': type,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      items: pulumi.decodeInput(
        map['items'],
        (value) =>
            pulumi.decodeObjectList(value, GetZeroTrustListsResultItem.fromMap),
      ),
      listCount: pulumi.decodeInput(map['listCount'], pulumi.decodeNumber),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
