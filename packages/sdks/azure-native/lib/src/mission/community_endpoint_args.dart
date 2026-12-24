// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'community_endpoint_destination_rule.dart';

/// {@template pulumi_mission_community_endpoint_args_doc}
/// The set of arguments for CommunityEndpoint.
/// {@endtemplate}
/// {@macro pulumi_mission_community_endpoint_args_doc}
class const CommunityEndpointArgs({
  /// The name of the Community Endpoint Resource
  final pulumi.Input<String?>? communityEndpointName,

  /// The name of the communityResource Resource
  required final pulumi.Input<String> communityName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Community Endpoint Rule Collection.
  required final pulumi.Input<List<CommunityEndpointDestinationRule>>
  ruleCollection,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communityEndpointName': ?communityEndpointName,
      'communityName': communityName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'ruleCollection':
          pulumi.Input.mapInputValue<
            List<CommunityEndpointDestinationRule>,
            List<Map<String, dynamic>>
          >(
            ruleCollection,
            (value) =>
                pulumi.Input.encodeList<
                  CommunityEndpointDestinationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communityEndpointName: pulumi.decodeOptionalInput(
        map['communityEndpointName'],
        pulumi.decodeString,
      ),
      communityName: pulumi.decodeInput(
        map['communityName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleCollection: pulumi.decodeInput(
        map['ruleCollection'],
        (value) => pulumi.decodeObjectList(
          value,
          CommunityEndpointDestinationRule.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
