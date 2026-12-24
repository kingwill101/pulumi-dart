// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workgroup_endpoint.dart';

/// Result data returned by getWorkgroup.
class const GetWorkgroupResult({
  /// ARN of the Redshift Serverless Workgroup.
  final String? arn,

  /// The endpoint that is created from the workgroup. See `Endpoint` below.
  final List<GetWorkgroupEndpoint>? endpoints,

  /// Value that specifies whether to turn on enhanced VPC routing, which forces Amazon Redshift Serverless to route traffic through your VPC instead of over the internet.
  final bool? enhancedVpcRouting,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? namespaceName,

  /// A value that specifies whether the workgroup can be accessed from a public network.
  final bool? publiclyAccessible,
  final String? region,

  /// An array of security group IDs to associate with the workgroup.
  final List<String>? securityGroupIds,

  /// An array of VPC subnet IDs to associate with the workgroup. When set, must contain at least three subnets spanning three Availability Zones. A minimum number of IP addresses is required and scales with the Base Capacity. For more information, see the following [AWS document](https://docs.aws.amazon.com/redshift/latest/mgmt/serverless-known-issues.html).
  final List<String>? subnetIds,

  /// The name of the track for the workgroup.
  final String? trackName,

  /// The Redshift Workgroup ID.
  final String? workgroupId,
  final String? workgroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'endpoints': ?switch (endpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetWorkgroupEndpoint, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'enhancedVpcRouting': ?enhancedVpcRouting,
      'id': ?id,
      'namespaceName': ?namespaceName,
      'publiclyAccessible': ?publiclyAccessible,
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'subnetIds': ?subnetIds,
      'trackName': ?trackName,
      'workgroupId': ?workgroupId,
      'workgroupName': ?workgroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      endpoints: pulumi.decodeOptional(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(value, GetWorkgroupEndpoint.fromMap),
      ),
      enhancedVpcRouting: pulumi.decodeOptional(
        map['enhancedVpcRouting'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      namespaceName: pulumi.decodeOptional(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      publiclyAccessible: pulumi.decodeOptional(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptional(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetIds: pulumi.decodeOptional(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trackName: pulumi.decodeOptional(map['trackName'], pulumi.decodeString),
      workgroupId: pulumi.decodeOptional(
        map['workgroupId'],
        pulumi.decodeString,
      ),
      workgroupName: pulumi.decodeOptional(
        map['workgroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
