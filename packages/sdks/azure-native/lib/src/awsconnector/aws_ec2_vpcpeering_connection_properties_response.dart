// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_response.dart';

/// Definition of awsEc2VPCPeeringConnection
class const AwsEc2VPCPeeringConnectionPropertiesResponse({
  /// Property id
  final pulumi.Input<String?>? id,

  /// The AWS account ID of the owner of the accepter VPC.
  final pulumi.Input<String?>? peerOwnerId,

  /// The Region code for the accepter VPC, if the accepter VPC is located in a Region other than the Region in which you make the request.
  final pulumi.Input<String?>? peerRegion,

  /// The Amazon Resource Name (ARN) of the VPC peer role for the peering connection in another AWS account.
  final pulumi.Input<String?>? peerRoleArn,

  /// The ID of the VPC with which you are creating the VPC peering connection. You must specify this parameter in the request.
  final pulumi.Input<String?>? peerVpcId,

  /// Property tags
  final pulumi.Input<List<TagResponse>?>? tags,

  /// The ID of the VPC.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'peerOwnerId': ?peerOwnerId,
      'peerRegion': ?peerRegion,
      'peerRoleArn': ?peerRoleArn,
      'peerVpcId': ?peerVpcId,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      peerOwnerId: pulumi.decodeOptionalInput(
        map['peerOwnerId'],
        pulumi.decodeString,
      ),
      peerRegion: pulumi.decodeOptionalInput(
        map['peerRegion'],
        pulumi.decodeString,
      ),
      peerRoleArn: pulumi.decodeOptionalInput(
        map['peerRoleArn'],
        pulumi.decodeString,
      ),
      peerVpcId: pulumi.decodeOptionalInput(
        map['peerVpcId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
