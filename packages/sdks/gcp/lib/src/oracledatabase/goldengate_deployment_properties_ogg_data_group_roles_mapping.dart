// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateDeploymentPropertiesOggDataGroupRolesMapping({
  /// (Output)
  /// The administrator group id.
  final pulumi.Input<String?>? administratorGroupId,

  /// (Output)
  /// The operator group id.
  final pulumi.Input<String?>? operatorGroupId,

  /// (Output)
  /// The security group id.
  final pulumi.Input<String?>? securityGroupId,

  /// (Output)
  /// The user group id.
  ///
  /// &lt;a name="nestedPropertiesPlacements"&gt;&lt;/a&gt;The `placements` block contains:
  final pulumi.Input<String?>? userGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorGroupId': ?administratorGroupId,
      'operatorGroupId': ?operatorGroupId,
      'securityGroupId': ?securityGroupId,
      'userGroupId': ?userGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorGroupId: pulumi.decodeOptionalInput(
        map['administratorGroupId'],
        pulumi.decodeString,
      ),
      operatorGroupId: pulumi.decodeOptionalInput(
        map['operatorGroupId'],
        pulumi.decodeString,
      ),
      securityGroupId: pulumi.decodeOptionalInput(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
      userGroupId: pulumi.decodeOptionalInput(
        map['userGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
