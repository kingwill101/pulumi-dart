// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_entity_reference_response.dart';
import 'sub_resource_response.dart';
import 'virtual_machine_scale_set_public_ipaddress_configuration_response.dart';

/// Describes a virtual machine scale set network profile's IP configuration.
class const VirtualMachineScaleSetIPConfigurationResponse({
  /// Specifies an array of references to backend address pools of application gateways. A scale set can reference backend address pools of multiple application gateways. Multiple scale sets cannot use the same application gateway.
  final pulumi.Input<List<SubResourceResponse>?>?
  applicationGatewayBackendAddressPools,

  /// Specifies an array of references to application security group.
  final pulumi.Input<List<SubResourceResponse>?>? applicationSecurityGroups,

  /// Specifies an array of references to backend address pools of load balancers. A scale set can reference backend address pools of one public and one internal load balancer. Multiple scale sets cannot use the same basic sku load balancer.
  final pulumi.Input<List<SubResourceResponse>?>?
  loadBalancerBackendAddressPools,

  /// Specifies an array of references to inbound Nat pools of the load balancers. A scale set can reference inbound nat pools of one public and one internal load balancer. Multiple scale sets cannot use the same basic sku load balancer.
  final pulumi.Input<List<SubResourceResponse>?>? loadBalancerInboundNatPools,

  /// The IP configuration name.
  required final pulumi.Input<String> name,

  /// Specifies the primary network interface in case the virtual machine has more than 1 network interface.
  final pulumi.Input<bool?>? primary,

  /// Available from Api-Version 2017-03-30 onwards, it represents whether the specific ipconfiguration is IPv4 or IPv6. Default is taken as IPv4.  Possible values are: 'IPv4' and 'IPv6'.
  final pulumi.Input<String?>? privateIPAddressVersion,

  /// The publicIPAddressConfiguration.
  final pulumi.Input<
    VirtualMachineScaleSetPublicIPAddressConfigurationResponse?
  >?
  publicIPAddressConfiguration,

  /// Specifies the identifier of the subnet.
  final pulumi.Input<ApiEntityReferenceResponse?>? subnet,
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
      'loadBalancerInboundNatPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            loadBalancerInboundNatPools,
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
            VirtualMachineScaleSetPublicIPAddressConfigurationResponse,
            Map<String, dynamic>
          >(publicIPAddressConfiguration, (value) => value.toMap()),
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            ApiEntityReferenceResponse,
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
      loadBalancerInboundNatPools: pulumi.decodeOptionalInput(
        map['loadBalancerInboundNatPools'],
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
        VirtualMachineScaleSetPublicIPAddressConfigurationResponse.fromMap,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        ApiEntityReferenceResponse.fromMap,
      ),
    );
  }
}
