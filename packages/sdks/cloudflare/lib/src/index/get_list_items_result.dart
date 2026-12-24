// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_list_items_result_hostname.dart';
import 'get_list_items_result_redirect.dart';

class const GetListItemsResult({
  /// Defines a non-negative 32 bit integer.
  required final pulumi.Input<int> asn,

  /// Defines	an informative summary of the list item.
  required final pulumi.Input<String> comment,

  /// The RFC 3339 timestamp of when the item was created.
  required final pulumi.Input<String> createdOn,

  /// Hostnames support ASCII(7) letters from a to z, the digits from 0 to 9, wildcards (*), and the hyphen (-).
  required final pulumi.Input<GetListItemsResultHostname> hostname,

  /// Defines the unique ID of the item in the List.
  required final pulumi.Input<String> id,

  /// An IPv4 address, an IPv4 CIDR, an IPv6 address, or an IPv6 CIDR.
  required final pulumi.Input<String> ip,

  /// The RFC 3339 timestamp of when the item was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// The definition of the redirect.
  required final pulumi.Input<GetListItemsResultRedirect> redirect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': asn,
      'comment': comment,
      'createdOn': createdOn,
      'hostname':
          pulumi.Input.mapInputValue<
            GetListItemsResultHostname,
            Map<String, dynamic>
          >(hostname, (value) => value.toMap()),
      'id': id,
      'ip': ip,
      'modifiedOn': modifiedOn,
      'redirect':
          pulumi.Input.mapInputValue<
            GetListItemsResultRedirect,
            Map<String, dynamic>
          >(redirect, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeInput(map['asn'], pulumi.decodeInt),
      comment: pulumi.decodeInput(map['comment'], pulumi.decodeString),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      hostname: pulumi.decodeObjectInput(
        map['hostname'],
        GetListItemsResultHostname.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      redirect: pulumi.decodeObjectInput(
        map['redirect'],
        GetListItemsResultRedirect.fromMap,
      ),
    );
  }
}
