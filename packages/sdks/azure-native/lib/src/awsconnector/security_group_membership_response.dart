// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of SecurityGroupMembership
class const SecurityGroupMembershipResponse({
  /// &lt;p&gt;The unique ID for this security group.&lt;/p&gt;
  final pulumi.Input<String?>? securityGroupIdentifier,

  /// &lt;p&gt;The status of this security group.&lt;/p&gt;
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityGroupIdentifier': ?securityGroupIdentifier,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityGroupIdentifier: pulumi.decodeOptionalInput(
        map['securityGroupIdentifier'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
