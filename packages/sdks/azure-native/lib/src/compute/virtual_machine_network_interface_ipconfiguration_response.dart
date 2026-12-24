// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';
import 'virtual_machine_public_ipaddress_configuration_response.dart';

/// Describes a virtual machine network profile's IP configuration.
class const VirtualMachineNetworkInterfaceIPConfigurationResponse({
  /// Specifies an array of references to backend address pools of application gateways. A virtual machine can reference backend address pools of multiple application gateways. Multiple virtual machines cannot use the same application gateway.
  final pulumi.Input<List<SubResourceResponse>?>?
  applicationGatewayBackendAddressPools,

  /// Specifies an array of references to application security group.
  final pulumi.Input<List<SubResourceResponse>?>? applicationSecurityGroups,

  /// Specifies an array of references to backend address pools of load balancers. A virtual machine can reference backend address pools of one public and one internal load balancer. [Multiple virtual machines cannot use the same basic sku load balancer].
  final pulumi.Input<List<SubResourceResponse>?>?
  loadBalancerBackendAddressPools,

  /// The IP configuration name.
  required final pulumi.Input<String> name,

  /// Specifies the primary network interface in case the virtual machine has more than 1 network interface.
  final pulumi.Input<bool?>? primary,

  /// Available from Api-Version 2017-03-30 onwards, it represents whether the specific ipconfiguration is IPv4 or IPv6. Default is taken as IPv4.  Possible values are: 'IPv4' and 'IPv6'.
  final pulumi.Input<String?>? privateIPAddressVersion,

  /// The publicIPAddressConfiguration.
  final pulumi.Input<VirtualMachinePublicIPAddressConfigurationResponse?>?
  publicIPAddressConfiguration,

  /// Specifies the identifier of the subnet.
  final pulumi.Input<SubResourceResponse?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationGatewayBackendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            applicationGatewayBackendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'applicationSecurityGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            applicationSecurityGroups,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancerBackendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            loadBalancerBackendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'primary': ?primary,
      'privateIPAddressVersion': ?privateIPAddressVersion,
      'publicIPAddressConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachinePublicIPAddressConfigurationResponse,
            Map<String, dynamic>
          >(publicIPAddressConfiguration, (value) => value.toMap()),
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationGatewayBackendAddressPools: pulumi.decodeOptionalInput(
        map['applicationGatewayBackendAddressPools'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      applicationSecurityGroups: pulumi.decodeOptionalInput(
        map['applicationSecurityGroups'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      loadBalancerBackendAddressPools: pulumi.decodeOptionalInput(
        map['loadBalancerBackendAddressPools'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      privateIPAddressVersion: pulumi.decodeOptionalInput(
        map['privateIPAddressVersion'],
        pulumi.decodeString,
      ),
      publicIPAddressConfiguration: pulumi.decodeOptionalObjectInput(
        map['publicIPAddressConfiguration'],
        VirtualMachinePublicIPAddressConfigurationResponse.fromMap,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
