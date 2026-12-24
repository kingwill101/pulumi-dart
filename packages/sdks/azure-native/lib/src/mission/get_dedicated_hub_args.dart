// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mission_get_dedicated_hub_args_doc}
/// Arguments for getDedicatedHub.
/// {@endtemplate}
/// {@macro pulumi_mission_get_dedicated_hub_args_doc}
class const GetDedicatedHubArgs({
  /// The name of the communityResource Resource
  required final pulumi.Input<String> communityName,

  /// The name of the Dedicated Hub Resource
  required final pulumi.Input<String> dedicatedHubName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communityName': communityName,
      'dedicatedHubName': dedicatedHubName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communityName: pulumi.decodeInput(
        map['communityName'],
        pulumi.decodeString,
      ),
      dedicatedHubName: pulumi.decodeInput(
        map['dedicatedHubName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
