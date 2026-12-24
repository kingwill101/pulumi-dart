// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'profile_container_network_interface.dart';

/// Input properties used for looking up and filtering Profile resources.
class const ProfileState({
  /// A `containerNetworkInterface` block as documented below.
  final pulumi.Input<ProfileContainerNetworkInterface?>?
  containerNetworkInterface,

  /// A list of Container Network Interface IDs.
  final pulumi.Input<List<String>?>? containerNetworkInterfaceIds,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Network Profile. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags assigned to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerNetworkInterface':
          ?pulumi.Input.mapOptionalInputValue<
            ProfileContainerNetworkInterface,
            Map<String, dynamic>
          >(containerNetworkInterface, (value) => value.toMap()),
      'containerNetworkInterfaceIds': ?containerNetworkInterfaceIds,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerNetworkInterface: pulumi.decodeOptionalObjectInput(
        map['containerNetworkInterface'],
        ProfileContainerNetworkInterface.fromMap,
      ),
      containerNetworkInterfaceIds: pulumi.decodeOptionalInput(
        map['containerNetworkInterfaceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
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
