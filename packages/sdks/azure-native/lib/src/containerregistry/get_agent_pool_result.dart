// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getAgentPool.
class const GetAgentPoolResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The count of agent machine
  final int? count,

  /// The resource ID.
  final String? id,

  /// The location of the resource. This cannot be changed after the resource is created.
  final String? location,

  /// The name of the resource.
  final String? name,

  /// The OS of agent machine
  final String? os,

  /// The provisioning state of this agent pool
  final String? provisioningState,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// The tags of the resource.
  final Map<String, String>? tags,

  /// The Tier of agent machine
  final String? tier,

  /// The type of the resource.
  final String? type,

  /// The Virtual Network Subnet Resource Id of the agent machine
  final String? virtualNetworkSubnetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'count': ?count,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'os': ?os,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'tier': ?tier,
      'type': ?type,
      'virtualNetworkSubnetResourceId': ?virtualNetworkSubnetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      count: pulumi.decodeOptional(map['count'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      os: pulumi.decodeOptional(map['os'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeOptional(map['tier'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualNetworkSubnetResourceId: pulumi.decodeOptional(
        map['virtualNetworkSubnetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
