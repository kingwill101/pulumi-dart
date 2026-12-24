// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of UserIdGroupPair
class const UserIdGroupPairResponse({
  /// &lt;p&gt;A description for the security group rule that references this user ID group pair.&lt;/p&gt; &lt;p&gt;Constraints: Up to 255 characters in length. Allowed characters are a-z, A-Z, 0-9, spaces, and ._-:/()#,@[]+=;{}!$*&lt;/p&gt;
  final pulumi.Input<String?>? description,

  /// &lt;p&gt;The ID of the security group.&lt;/p&gt;
  final pulumi.Input<String?>? groupId,

  /// &lt;p&gt;[Default VPC] The name of the security group. For a security group in a nondefault VPC, use the security group ID. &lt;/p&gt; &lt;p&gt;For a referenced security group in another VPC, this value is not returned if the referenced security group is deleted.&lt;/p&gt;
  final pulumi.Input<String?>? groupName,

  /// &lt;p&gt;The status of a VPC peering connection, if applicable.&lt;/p&gt;
  final pulumi.Input<String?>? peeringStatus,

  /// &lt;p&gt;The ID of an Amazon Web Services account.&lt;/p&gt; &lt;p&gt;For a referenced security group in another VPC, the account ID of the referenced security group is returned in the response. If the referenced security group is deleted, this value is not returned.&lt;/p&gt;
  final pulumi.Input<String?>? userId,

  /// &lt;p&gt;The ID of the VPC for the referenced security group, if applicable.&lt;/p&gt;
  final pulumi.Input<String?>? vpcId,

  /// &lt;p&gt;The ID of the VPC peering connection, if applicable.&lt;/p&gt;
  final pulumi.Input<String?>? vpcPeeringConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'groupId': ?groupId,
      'groupName': ?groupName,
      'peeringStatus': ?peeringStatus,
      'userId': ?userId,
      'vpcId': ?vpcId,
      'vpcPeeringConnectionId': ?vpcPeeringConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
      peeringStatus: pulumi.decodeOptionalInput(
        map['peeringStatus'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
      vpcPeeringConnectionId: pulumi.decodeOptionalInput(
        map['vpcPeeringConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
