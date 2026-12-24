// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_network_interface_configuration_response.dart';
import 'container_network_interface_response.dart';

/// Result data returned by getNetworkProfile.
class const GetNetworkProfileResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// List of chid container network interface configurations.
  final List<ContainerNetworkInterfaceConfigurationResponse>?
  containerNetworkInterfaceConfigurations,

  /// List of child container network interfaces.
  final List<ContainerNetworkInterfaceResponse>? containerNetworkInterfaces,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The provisioning state of the network profile resource.
  final String? provisioningState,

  /// The resource GUID property of the network profile resource.
  final String? resourceGuid,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'containerNetworkInterfaceConfigurations':
          ?switch (containerNetworkInterfaceConfigurations) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                ContainerNetworkInterfaceConfigurationResponse,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'containerNetworkInterfaces': ?switch (containerNetworkInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ContainerNetworkInterfaceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      containerNetworkInterfaceConfigurations: pulumi.decodeOptional(
        map['containerNetworkInterfaceConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ContainerNetworkInterfaceConfigurationResponse.fromMap,
        ),
      ),
      containerNetworkInterfaces: pulumi.decodeOptional(
        map['containerNetworkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          ContainerNetworkInterfaceResponse.fromMap,
        ),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
