// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_network_configuration_endpoint_configuration.dart';

class const PoolNetworkConfiguration({
  /// Whether to enable accelerated networking. Possible values are `true` and `false`. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? acceleratedNetworkingEnabled,

  /// The scope of dynamic vnet assignment. Allowed values: `none`, `job`. Changing this forces a new resource to be created. Defaults to `none`.
  final pulumi.Input<String?>? dynamicVnetAssignmentScope,

  /// A list of `endpointConfiguration` blocks that can be used to address specific ports on an individual compute node externally as defined below. Set as documented in the inboundNatPools block below. Changing this forces a new resource to be created.
  final pulumi.Input<List<PoolNetworkConfigurationEndpointConfiguration>?>?
  endpointConfigurations,

  /// Type of public IP address provisioning. Supported values are `BatchManaged`, `UserManaged` and `NoPublicIPAddresses`.
  final pulumi.Input<String?>? publicAddressProvisioningType,

  /// A list of public IP ids that will be allocated to nodes. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? publicIps,

  /// The ARM resource identifier of the virtual network subnet which the compute nodes of the pool will join. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratedNetworkingEnabled': ?acceleratedNetworkingEnabled,
      'dynamicVnetAssignmentScope': ?dynamicVnetAssignmentScope,
      'endpointConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolNetworkConfigurationEndpointConfiguration>,
            List<Map<String, dynamic>>
          >(
            endpointConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  PoolNetworkConfigurationEndpointConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicAddressProvisioningType': ?publicAddressProvisioningType,
      'publicIps': ?publicIps,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratedNetworkingEnabled: pulumi.decodeOptionalInput(
        map['acceleratedNetworkingEnabled'],
        pulumi.decodeBool,
      ),
      dynamicVnetAssignmentScope: pulumi.decodeOptionalInput(
        map['dynamicVnetAssignmentScope'],
        pulumi.decodeString,
      ),
      endpointConfigurations: pulumi.decodeOptionalInput(
        map['endpointConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          PoolNetworkConfigurationEndpointConfiguration.fromMap,
        ),
      ),
      publicAddressProvisioningType: pulumi.decodeOptionalInput(
        map['publicAddressProvisioningType'],
        pulumi.decodeString,
      ),
      publicIps: pulumi.decodeOptionalInput(
        map['publicIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
