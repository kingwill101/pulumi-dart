// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of VpcSecurityGroupMembership
class const VpcSecurityGroupMembershipResponse({
  /// &lt;p&gt;The status of the VPC security group.&lt;/p&gt;
  final pulumi.Input<String?>? status,

  /// &lt;p&gt;The VPC security group ID.&lt;/p&gt;
  final pulumi.Input<String?>? vpcSecurityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status': ?status,
      'vpcSecurityGroupId': ?vpcSecurityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      vpcSecurityGroupId: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
