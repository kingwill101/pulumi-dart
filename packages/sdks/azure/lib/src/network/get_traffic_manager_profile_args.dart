// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_traffic_manager_profile_get_traffic_manager_profile_args_doc}
/// Arguments for getTrafficManagerProfile.
/// {@endtemplate}
/// {@macro pulumi_network_get_traffic_manager_profile_get_traffic_manager_profile_args_doc}
class const GetTrafficManagerProfileArgs({
  /// Specifies the name of the Traffic Manager Profile.
  required final pulumi.Input<String> name,

  /// Specifies the name of the resource group the Traffic Manager Profile is located in.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Indicates whether Traffic View is enabled for the Traffic Manager profile.
  final pulumi.Input<bool?>? trafficViewEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'trafficViewEnabled': ?trafficViewEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trafficViewEnabled: pulumi.decodeOptionalInput(
        map['trafficViewEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
