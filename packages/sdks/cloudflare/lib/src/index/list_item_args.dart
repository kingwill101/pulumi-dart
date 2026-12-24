// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'list_item_hostname.dart';
import 'list_item_redirect.dart';

/// {@template pulumi_index_list_item_list_item_args_doc}
/// The set of arguments for ListItem.
/// {@endtemplate}
/// {@macro pulumi_index_list_item_list_item_args_doc}
class const ListItemArgs({
  /// The Account ID for this resource.
  required final pulumi.Input<String> accountId,

  /// A non-negative 32 bit integer
  final pulumi.Input<int?>? asn,

  /// An informative summary of the list item.
  final pulumi.Input<String?>? comment,

  /// Hostnames support ASCII(7) letters from a to z, the digits from 0 to 9, wildcards (*), and the hyphen (-).
  final pulumi.Input<ListItemHostname?>? hostname,

  /// An IPv4 address, an IPv4 CIDR, an IPv6 address, or an IPv6 CIDR.
  final pulumi.Input<String?>? ip,

  /// The unique ID of the list.
  required final pulumi.Input<String> listId,

  /// The definition of the redirect.
  final pulumi.Input<ListItemRedirect?>? redirect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'asn': ?asn,
      'comment': ?comment,
      'hostname':
          ?pulumi.Input.mapOptionalInputValue<
            ListItemHostname,
            Map<String, dynamic>
          >(hostname, (value) => value.toMap()),
      'ip': ?ip,
      'listId': listId,
      'redirect':
          ?pulumi.Input.mapOptionalInputValue<
            ListItemRedirect,
            Map<String, dynamic>
          >(redirect, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      asn: pulumi.decodeOptionalInput(map['asn'], pulumi.decodeInt),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      hostname: pulumi.decodeOptionalObjectInput(
        map['hostname'],
        ListItemHostname.fromMap,
      ),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      listId: pulumi.decodeInput(map['listId'], pulumi.decodeString),
      redirect: pulumi.decodeOptionalObjectInput(
        map['redirect'],
        ListItemRedirect.fromMap,
      ),
    );
  }
}
