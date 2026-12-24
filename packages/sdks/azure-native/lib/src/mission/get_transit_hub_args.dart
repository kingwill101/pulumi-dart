// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mission_get_transit_hub_args_doc}
/// Arguments for getTransitHub.
/// {@endtemplate}
/// {@macro pulumi_mission_get_transit_hub_args_doc}
class const GetTransitHubArgs({
  /// The name of the communityResource Resource
  required final pulumi.Input<String> communityName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the TransitHub Resource
  required final pulumi.Input<String> transitHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communityName': communityName,
      'resourceGroupName': resourceGroupName,
      'transitHubName': transitHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communityName: pulumi.decodeInput(
        map['communityName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      transitHubName: pulumi.decodeInput(
        map['transitHubName'],
        pulumi.decodeString,
      ),
    );
  }
}
