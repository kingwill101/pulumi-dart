// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_list_item_hostname.dart';
import 'get_list_item_redirect.dart';

class const GetListItem({
  /// A non-negative 32 bit integer
  required final pulumi.Input<int> asn,

  /// An informative summary of the list item.
  required final pulumi.Input<String> comment,

  /// Valid characters for hostnames are ASCII(7) letters from a to z, the digits from 0 to 9, wildcards (*), and the hyphen (-).
  required final pulumi.Input<GetListItemHostname> hostname,

  /// An IPv4 address, an IPv4 CIDR, an IPv6 address, or an IPv6 CIDR.
  required final pulumi.Input<String> ip,

  /// The definition of the redirect.
  required final pulumi.Input<GetListItemRedirect> redirect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': asn,
      'comment': comment,
      'hostname':
          pulumi.Input.mapInputValue<GetListItemHostname, Map<String, dynamic>>(
            hostname,
            (value) => value.toMap(),
          ),
      'ip': ip,
      'redirect':
          pulumi.Input.mapInputValue<GetListItemRedirect, Map<String, dynamic>>(
            redirect,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeInput(map['asn'], pulumi.decodeInt),
      comment: pulumi.decodeInput(map['comment'], pulumi.decodeString),
      hostname: pulumi.decodeObjectInput(
        map['hostname'],
        GetListItemHostname.fromMap,
      ),
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
      redirect: pulumi.decodeObjectInput(
        map['redirect'],
        GetListItemRedirect.fromMap,
      ),
    );
  }
}
