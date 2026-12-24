// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'list_item_hostname.dart';
import 'list_item_redirect.dart';

/// Input properties used for looking up and filtering ListItem resources.
class const ListItemState({
  /// The Account ID for this resource.
  final pulumi.Input<String?>? accountId,

  /// A non-negative 32 bit integer
  final pulumi.Input<int?>? asn,

  /// An informative summary of the list item.
  final pulumi.Input<String?>? comment,

  /// The RFC 3339 timestamp of when the item was created.
  final pulumi.Input<String?>? createdOn,

  /// Hostnames support ASCII(7) letters from a to z, the digits from 0 to 9, wildcards (*), and the hyphen (-).
  final pulumi.Input<ListItemHostname?>? hostname,

  /// An IPv4 address, an IPv4 CIDR, an IPv6 address, or an IPv6 CIDR.
  final pulumi.Input<String?>? ip,

  /// The unique ID of the list.
  final pulumi.Input<String?>? listId,

  /// The RFC 3339 timestamp of when the item was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// The unique operation ID of the asynchronous action.
  final pulumi.Input<String?>? operationId,

  /// The definition of the redirect.
  final pulumi.Input<ListItemRedirect?>? redirect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'asn': ?asn,
      'comment': ?comment,
      'createdOn': ?createdOn,
      'hostname':
          ?pulumi.Input.mapOptionalInputValue<
            ListItemHostname,
            Map<String, dynamic>
          >(hostname, (value) => value.toMap()),
      'ip': ?ip,
      'listId': ?listId,
      'modifiedOn': ?modifiedOn,
      'operationId': ?operationId,
      'redirect':
          ?pulumi.Input.mapOptionalInputValue<
            ListItemRedirect,
            Map<String, dynamic>
          >(redirect, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      asn: pulumi.decodeOptionalInput(map['asn'], pulumi.decodeInt),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalObjectInput(
        map['hostname'],
        ListItemHostname.fromMap,
      ),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      listId: pulumi.decodeOptionalInput(map['listId'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      operationId: pulumi.decodeOptionalInput(
        map['operationId'],
        pulumi.decodeString,
      ),
      redirect: pulumi.decodeOptionalObjectInput(
        map['redirect'],
        ListItemRedirect.fromMap,
      ),
    );
  }
}
