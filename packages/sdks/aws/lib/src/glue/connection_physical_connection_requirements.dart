// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionPhysicalConnectionRequirements({
  /// Availability zone of the connection. This field is redundant and implied by `subnetId`, but is currently an API requirement.
  final pulumi.Input<String?>? availabilityZone,

  /// Security group ID list used by the connection.
  final pulumi.Input<List<String>?>? securityGroupIdLists,

  /// Subnet ID used by the connection.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'securityGroupIdLists': ?securityGroupIdLists,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      securityGroupIdLists: pulumi.decodeOptionalInput(
        map['securityGroupIdLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
