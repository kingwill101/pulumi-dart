// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pool_network_configuration_endpoint_configuration.dart';

class const GetPoolNetworkConfiguration({
  required final pulumi.Input<bool> acceleratedNetworkingEnabled,

  /// The scope of dynamic vnet assignment.
  required final pulumi.Input<String> dynamicVnetAssignmentScope,

  /// The inbound NAT pools that are used to address specific ports on the individual compute node externally.
  required final pulumi.Input<
    List<GetPoolNetworkConfigurationEndpointConfiguration>
  >
  endpointConfigurations,

  /// Type of public IP address provisioning.
  required final pulumi.Input<String> publicAddressProvisioningType,

  /// A list of public IP ids that will be allocated to nodes.
  required final pulumi.Input<List<String>> publicIps,

  /// The ARM resource identifier of the virtual network subnet which the compute nodes of the pool are joined too.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratedNetworkingEnabled': acceleratedNetworkingEnabled,
      'dynamicVnetAssignmentScope': dynamicVnetAssignmentScope,
      'endpointConfigurations':
          pulumi.Input.mapInputValue<
            List<GetPoolNetworkConfigurationEndpointConfiguration>,
            List<Map<String, dynamic>>
          >(
            endpointConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetPoolNetworkConfigurationEndpointConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicAddressProvisioningType': publicAddressProvisioningType,
      'publicIps': publicIps,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratedNetworkingEnabled: pulumi.decodeInput(
        map['acceleratedNetworkingEnabled'],
        pulumi.decodeBool,
      ),
      dynamicVnetAssignmentScope: pulumi.decodeInput(
        map['dynamicVnetAssignmentScope'],
        pulumi.decodeString,
      ),
      endpointConfigurations: pulumi.decodeInput(
        map['endpointConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPoolNetworkConfigurationEndpointConfiguration.fromMap,
        ),
      ),
      publicAddressProvisioningType: pulumi.decodeInput(
        map['publicAddressProvisioningType'],
        pulumi.decodeString,
      ),
      publicIps: pulumi.decodeInput(
        map['publicIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
