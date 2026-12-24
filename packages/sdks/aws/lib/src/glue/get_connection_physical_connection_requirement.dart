// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConnectionPhysicalConnectionRequirement({
  /// Availability Zone used by the connection.
  required final pulumi.Input<String> availabilityZone,

  /// List of security group IDs used by the connection.
  required final pulumi.Input<List<String>> securityGroupIdLists,

  /// Subnet ID used by the connection.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': availabilityZone,
      'securityGroupIdLists': securityGroupIdLists,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      securityGroupIdLists: pulumi.decodeInput(
        map['securityGroupIdLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
