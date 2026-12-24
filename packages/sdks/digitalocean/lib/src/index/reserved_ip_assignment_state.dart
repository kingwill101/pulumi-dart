// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ReservedIpAssignment resources.
class const ReservedIpAssignmentState({
  /// The ID of Droplet that the reserved IP will be assigned to.
  final pulumi.Input<int?>? dropletId,

  /// The reserved IP to assign to the Droplet.
  final pulumi.Input<String?>? ipAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dropletId': ?dropletId, 'ipAddress': ?ipAddress};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropletId: pulumi.decodeOptionalInput(map['dropletId'], pulumi.decodeInt),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
