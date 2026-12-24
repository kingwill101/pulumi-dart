// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_network_interface_configuration.dart';

/// {@template pulumi_network_network_profile_args_doc}
/// The set of arguments for NetworkProfile.
/// {@endtemplate}
/// {@macro pulumi_network_network_profile_args_doc}
class const NetworkProfileArgs({
  /// List of chid container network interface configurations.
  final pulumi.Input<List<ContainerNetworkInterfaceConfiguration>?>?
  containerNetworkInterfaceConfigurations,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the network profile.
  final pulumi.Input<String?>? networkProfileName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerNetworkInterfaceConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerNetworkInterfaceConfiguration>,
            List<Map<String, dynamic>>
          >(
            containerNetworkInterfaceConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerNetworkInterfaceConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'location': ?location,
      'networkProfileName': ?networkProfileName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerNetworkInterfaceConfigurations: pulumi.decodeOptionalInput(
        map['containerNetworkInterfaceConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ContainerNetworkInterfaceConfiguration.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkProfileName: pulumi.decodeOptionalInput(
        map['networkProfileName'],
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
