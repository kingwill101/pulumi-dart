// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_list_item.dart';

/// {@template pulumi_index_zero_trust_list_zero_trust_list_args_doc}
/// The set of arguments for ZeroTrustList.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_list_zero_trust_list_args_doc}
class const ZeroTrustListArgs({
  /// Specify the Cloudflare account identifier.
  required final pulumi.Input<String> accountId,

  /// Provide the list description.
  final pulumi.Input<String?>? description,

  /// Add items to the list.
  final pulumi.Input<List<ZeroTrustListItem>?>? items,

  /// Specify the list name.
  required final pulumi.Input<String> name,

  /// Specify the list type.
  /// Available values: "SERIAL", "URL", "DOMAIN", "EMAIL", "IP", "CATEGORY", "LOCATION", "DEVICE", "AAGUID".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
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
      'name': name,
      'type': type,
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
        (value) => pulumi.decodeObjectList(value, ZeroTrustListItem.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
