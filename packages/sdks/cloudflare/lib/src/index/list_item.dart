// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'list_item_hostname.dart';
import 'list_item_redirect.dart';

class const ListItem({
  /// A non-negative 32 bit integer
  final pulumi.Input<int?>? asn,

  /// An informative summary of the list item.
  final pulumi.Input<String?>? comment,

  /// Valid characters for hostnames are ASCII(7) letters from a to z, the digits from 0 to 9, wildcards (*), and the hyphen (-).
  final pulumi.Input<ListItemHostname?>? hostname,

  /// An IPv4 address, an IPv4 CIDR, an IPv6 address, or an IPv6 CIDR.
  final pulumi.Input<String?>? ip,

  /// The definition of the redirect.
  final pulumi.Input<ListItemRedirect?>? redirect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': ?asn,
      'comment': ?comment,
      'hostname':
          ?pulumi.Input.mapOptionalInputValue<
            ListItemHostname,
            Map<String, dynamic>
          >(hostname, (value) => value.toMap()),
      'ip': ?ip,
      'redirect':
          ?pulumi.Input.mapOptionalInputValue<
            ListItemRedirect,
            Map<String, dynamic>
          >(redirect, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeOptionalInput(map['asn'], pulumi.decodeInt),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      hostname: pulumi.decodeOptionalObjectInput(
        map['hostname'],
        ListItemHostname.fromMap,
      ),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      redirect: pulumi.decodeOptionalObjectInput(
        map['redirect'],
        ListItemRedirect.fromMap,
      ),
    );
  }
}
