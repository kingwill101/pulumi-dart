// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_network_interface_configuration_response.dart';
import 'container_network_interface_ip_configuration_response.dart';
import 'container_response.dart';

/// Container network interface child resource.
class const ContainerNetworkInterfaceResponse({
  /// Reference to the container to which this container network interface is attached.
  final pulumi.Input<ContainerResponse?>? container,

  /// Container network interface configuration from which this container network interface is created.
  required final pulumi.Input<ContainerNetworkInterfaceConfigurationResponse>
  containerNetworkInterfaceConfiguration,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Reference to the ip configuration on this container nic.
  required final pulumi.Input<
    List<ContainerNetworkInterfaceIpConfigurationResponse>
  >
  ipConfigurations,

  /// The name of the resource. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the container network interface resource.
  required final pulumi.Input<String> provisioningState,

  /// Sub Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'container':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerResponse,
            Map<String, dynamic>
          >(container, (value) => value.toMap()),
      'containerNetworkInterfaceConfiguration':
          pulumi.Input.mapInputValue<
            ContainerNetworkInterfaceConfigurationResponse,
            Map<String, dynamic>
          >(containerNetworkInterfaceConfiguration, (value) => value.toMap()),
      'etag': etag,
      'id': ?id,
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<ContainerNetworkInterfaceIpConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerNetworkInterfaceIpConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'provisioningState': provisioningState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      container: pulumi.decodeOptionalObjectInput(
        map['container'],
        ContainerResponse.fromMap,
      ),
      containerNetworkInterfaceConfiguration: pulumi.decodeObjectInput(
        map['containerNetworkInterfaceConfiguration'],
        ContainerNetworkInterfaceConfigurationResponse.fromMap,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ContainerNetworkInterfaceIpConfigurationResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
