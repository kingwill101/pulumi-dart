// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_response.dart';

/// Definition of ReplicationSubnetGroup
class const ReplicationSubnetGroupResponse({
  /// &lt;p&gt;A description for the replication subnet group.&lt;/p&gt;
  final pulumi.Input<String?>? replicationSubnetGroupDescription,

  /// &lt;p&gt;The identifier of the replication instance subnet group.&lt;/p&gt;
  final pulumi.Input<String?>? replicationSubnetGroupIdentifier,

  /// &lt;p&gt;The status of the subnet group.&lt;/p&gt;
  final pulumi.Input<String?>? subnetGroupStatus,

  /// &lt;p&gt;The subnets that are in the subnet group.&lt;/p&gt;
  final pulumi.Input<List<SubnetResponse>?>? subnets,

  /// &lt;p&gt;The IP addressing protocol supported by the subnet group. This is used by a replication instance with values such as IPv4 only or Dual-stack that supports both IPv4 and IPv6 addressing. IPv6 only is not yet supported.&lt;/p&gt;
  final pulumi.Input<List<String>?>? supportedNetworkTypes,

  /// &lt;p&gt;The ID of the VPC.&lt;/p&gt;
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'replicationSubnetGroupDescription': ?replicationSubnetGroupDescription,
      'replicationSubnetGroupIdentifier': ?replicationSubnetGroupIdentifier,
      'subnetGroupStatus': ?subnetGroupStatus,
      'subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubnetResponse>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<SubnetResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'supportedNetworkTypes': ?supportedNetworkTypes,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicationSubnetGroupDescription: pulumi.decodeOptionalInput(
        map['replicationSubnetGroupDescription'],
        pulumi.decodeString,
      ),
      replicationSubnetGroupIdentifier: pulumi.decodeOptionalInput(
        map['replicationSubnetGroupIdentifier'],
        pulumi.decodeString,
      ),
      subnetGroupStatus: pulumi.decodeOptionalInput(
        map['subnetGroupStatus'],
        pulumi.decodeString,
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, SubnetResponse.fromMap),
      ),
      supportedNetworkTypes: pulumi.decodeOptionalInput(
        map['supportedNetworkTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
