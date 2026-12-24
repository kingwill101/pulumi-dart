// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_list_item.dart';

/// Input properties used for looking up and filtering ZeroTrustList resources.
class const ZeroTrustListState({
  /// Specify the Cloudflare account identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,

  /// Provide the list description.
  final pulumi.Input<String?>? description,

  /// Add items to the list.
  final pulumi.Input<List<ZeroTrustListItem>?>? items,

  /// Indicate the number of items in the list.
  final pulumi.Input<double?>? listCount,

  /// Specify the list name.
  final pulumi.Input<String?>? name,

  /// Specify the list type.
  /// Available values: "SERIAL", "URL", "DOMAIN", "EMAIL", "IP", "CATEGORY", "LOCATION", "DEVICE", "AAGUID".
  final pulumi.Input<String?>? type,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustListItem>,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustListItem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'listCount': ?listCount,
      'name': ?name,
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeObjectList(value, ZeroTrustListItem.fromMap),
      ),
      listCount: pulumi.decodeOptionalInput(
        map['listCount'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
