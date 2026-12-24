// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_list_get_list_args_doc}
/// Arguments for getList.
/// {@endtemplate}
/// {@macro pulumi_index_get_list_get_list_args_doc}
class const GetListArgs({
  /// The Account ID for this resource.
  final pulumi.Input<String?>? accountId,

  /// The unique ID of the list.
  required final pulumi.Input<String> listId,

  /// A search query to filter returned items. Its meaning depends on the list type: IP addresses must start with the provided string, hostnames and bulk redirects must contain the string, and ASNs must match the string exactly.
  final pulumi.Input<String?>? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'listId': listId,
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
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
    );
  }
}
