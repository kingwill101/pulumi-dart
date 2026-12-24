// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mission_get_community_endpoint_args_doc}
/// Arguments for getCommunityEndpoint.
/// {@endtemplate}
/// {@macro pulumi_mission_get_community_endpoint_args_doc}
class const GetCommunityEndpointArgs({
  /// The name of the Community Endpoint Resource
  required final pulumi.Input<String> communityEndpointName,

  /// The name of the communityResource Resource
  required final pulumi.Input<String> communityName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communityEndpointName': communityEndpointName,
      'communityName': communityName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communityEndpointName: pulumi.decodeInput(
        map['communityEndpointName'],
        pulumi.decodeString,
      ),
      communityName: pulumi.decodeInput(
        map['communityName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
