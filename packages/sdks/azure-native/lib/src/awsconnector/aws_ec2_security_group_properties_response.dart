// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_permission_response.dart';
import 'tag_response.dart';

/// Definition of awsEc2SecurityGroup
class const AwsEc2SecurityGroupPropertiesResponse({
  /// &lt;p&gt;A description of the security group.&lt;/p&gt;
  final pulumi.Input<String?>? description,

  /// &lt;p&gt;The ID of the security group.&lt;/p&gt;
  final pulumi.Input<String?>? groupId,

  /// &lt;p&gt;The name of the security group.&lt;/p&gt;
  final pulumi.Input<String?>? groupName,

  /// &lt;p&gt;The inbound rules associated with the security group.&lt;/p&gt;
  final pulumi.Input<List<IpPermissionResponse>?>? ipPermissions,

  /// &lt;p&gt;The outbound rules associated with the security group.&lt;/p&gt;
  final pulumi.Input<List<IpPermissionResponse>?>? ipPermissionsEgress,

  /// &lt;p&gt;The Amazon Web Services account ID of the owner of the security group.&lt;/p&gt;
  final pulumi.Input<String?>? ownerId,

  /// &lt;p&gt;Any tags assigned to the security group.&lt;/p&gt;
  final pulumi.Input<List<TagResponse>?>? tags,

  /// &lt;p&gt;The ID of the VPC for the security group.&lt;/p&gt;
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'groupId': ?groupId,
      'groupName': ?groupName,
      'ipPermissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpPermissionResponse>,
            List<Map<String, dynamic>>
          >(
            ipPermissions,
            (value) =>
                pulumi.Input.encodeList<
                  IpPermissionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipPermissionsEgress':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpPermissionResponse>,
            List<Map<String, dynamic>>
          >(
            ipPermissionsEgress,
            (value) =>
                pulumi.Input.encodeList<
                  IpPermissionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ownerId': ?ownerId,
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
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
      ipPermissions: pulumi.decodeOptionalInput(
        map['ipPermissions'],
        (value) => pulumi.decodeObjectList(value, IpPermissionResponse.fromMap),
      ),
      ipPermissionsEgress: pulumi.decodeOptionalInput(
        map['ipPermissionsEgress'],
        (value) => pulumi.decodeObjectList(value, IpPermissionResponse.fromMap),
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
