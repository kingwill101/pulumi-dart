// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mission_dedicated_hub_args_doc}
/// The set of arguments for DedicatedHub.
/// {@endtemplate}
/// {@macro pulumi_mission_dedicated_hub_args_doc}
class const DedicatedHubArgs({
  /// The name of the communityResource Resource
  required final pulumi.Input<String> communityName,

  /// The name of the Dedicated Hub Resource
  final pulumi.Input<String?>? dedicatedHubName,

  /// Designation of hub resource allocation (Pooled or Reserved)
  final pulumi.Input<dynamic>? designation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communityName': communityName,
      'dedicatedHubName': ?dedicatedHubName,
      'designation': ?designation,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communityName: pulumi.decodeInput(
        map['communityName'],
        pulumi.decodeString,
      ),
      dedicatedHubName: pulumi.decodeOptionalInput(
        map['dedicatedHubName'],
        pulumi.decodeString,
      ),
      designation: pulumi.decodeOptionalInput(
        map['designation'],
        (value) => value,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
