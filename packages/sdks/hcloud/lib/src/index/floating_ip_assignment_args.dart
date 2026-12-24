// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_floating_ip_assignment_floating_ip_assignment_args_doc}
/// The set of arguments for FloatingIpAssignment.
/// {@endtemplate}
/// {@macro pulumi_index_floating_ip_assignment_floating_ip_assignment_args_doc}
class const FloatingIpAssignmentArgs({
  /// ID of the Floating IP.
  required final pulumi.Input<int> floatingIpId,

  /// ID of the Server the Floating IP is assigned to.
  required final pulumi.Input<int> serverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'floatingIpId': floatingIpId,
      'serverId': serverId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      floatingIpId: pulumi.decodeInput(map['floatingIpId'], pulumi.decodeInt),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeInt),
    );
  }
}
