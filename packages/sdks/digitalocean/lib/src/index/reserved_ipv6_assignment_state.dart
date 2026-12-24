// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ReservedIpv6Assignment resources.
class const ReservedIpv6AssignmentState({
  /// The ID of Droplet that the reserved IPv6 will be assigned to.
  final pulumi.Input<int?>? dropletId,

  /// The reserved IPv6 to assign to the Droplet.
  final pulumi.Input<String?>? ip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dropletId': ?dropletId, 'ip': ?ip};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropletId: pulumi.decodeOptionalInput(map['dropletId'], pulumi.decodeInt),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
    );
  }
}
