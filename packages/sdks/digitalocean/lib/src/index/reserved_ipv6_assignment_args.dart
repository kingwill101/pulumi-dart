// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_reserved_ipv6_assignment_reserved_ipv6_assignment_args_doc}
/// The set of arguments for ReservedIpv6Assignment.
/// {@endtemplate}
/// {@macro pulumi_index_reserved_ipv6_assignment_reserved_ipv6_assignment_args_doc}
class const ReservedIpv6AssignmentArgs({
  /// The ID of Droplet that the reserved IPv6 will be assigned to.
  required final pulumi.Input<int> dropletId,

  /// The reserved IPv6 to assign to the Droplet.
  required final pulumi.Input<String> ip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dropletId': dropletId, 'ip': ip};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropletId: pulumi.decodeInput(map['dropletId'], pulumi.decodeInt),
      ip: pulumi.decodeInput(map['ip'], pulumi.decodeString),
    );
  }
}
