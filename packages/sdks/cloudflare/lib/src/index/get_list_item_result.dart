// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_list_item_hostname.dart';
import 'get_list_item_redirect.dart';

/// Result data returned by getListItem.
class const GetListItemResult({
  /// The Account ID for this resource.
  final String? accountId,

  /// Defines a non-negative 32 bit integer.
  final int? asn,

  /// Defines an informative summary of the list item.
  final String? comment,

  /// The RFC 3339 timestamp of when the list was created.
  final String? createdOn,

  /// Hostnames support ASCII(7) letters from a to z, the digits from 0 to 9, wildcards (*), and the hyphen (-).
  final GetListItemHostname? hostname,

  /// Defines the unique ID of the item in the List.
  final String? id,

  /// An IPv4 address, an IPv4 CIDR, an IPv6 address, or an IPv6 CIDR.
  final String? ip,

  /// Defines the unique ID of the item in the List.
  final String? itemId,

  /// The unique ID of the list.
  final String? listId,

  /// The RFC 3339 timestamp of when the list was last modified.
  final String? modifiedOn,

  /// The definition of the redirect.
  final GetListItemRedirect? redirect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'asn': ?asn,
      'comment': ?comment,
      'createdOn': ?createdOn,
      'hostname': ?hostname?.toMap(),
      'id': ?id,
      'ip': ?ip,
      'itemId': ?itemId,
      'listId': ?listId,
      'modifiedOn': ?modifiedOn,
      'redirect': ?redirect?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      asn: pulumi.decodeOptional(map['asn'], pulumi.decodeInt),
      comment: pulumi.decodeOptional(map['comment'], pulumi.decodeString),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      hostname: pulumi.decodeNullableObject(
        map['hostname'],
        GetListItemHostname.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ip: pulumi.decodeOptional(map['ip'], pulumi.decodeString),
      itemId: pulumi.decodeOptional(map['itemId'], pulumi.decodeString),
      listId: pulumi.decodeOptional(map['listId'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      redirect: pulumi.decodeNullableObject(
        map['redirect'],
        GetListItemRedirect.fromMap,
      ),
    );
  }
}
