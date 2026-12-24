// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_list_item_get_list_item_args_doc}
/// Arguments for getListItem.
/// {@endtemplate}
/// {@macro pulumi_index_get_list_item_get_list_item_args_doc}
class const GetListItemArgs({
  /// The Account ID for this resource.
  final pulumi.Input<String?>? accountId,

  /// Defines the unique ID of the item in the List.
  required final pulumi.Input<String> itemId,

  /// The unique ID of the list.
  required final pulumi.Input<String> listId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'itemId': itemId,
      'listId': listId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      itemId: pulumi.decodeInput(map['itemId'], pulumi.decodeString),
      listId: pulumi.decodeInput(map['listId'], pulumi.decodeString),
    );
  }
}
