// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_ipaddress_interface_endpoint_response.dart';
import 'sub_resource_response.dart';
import 'subnet_interface_endpoint_response.dart';

/// Frontend IP address of the load balancer.
class const FrontendIPConfigurationInterfaceEndpointResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Read only. Inbound pools URIs that use this frontend IP.
  required final pulumi.Input<List<SubResourceResponse>> inboundNatPools,

  /// Read only. Inbound rules URIs that use this frontend IP.
  required final pulumi.Input<List<SubResourceResponse>> inboundNatRules,

  /// Gets load balancing rules URIs that use this frontend IP.
  required final pulumi.Input<List<SubResourceResponse>> loadBalancingRules,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// Read only. Outbound rules URIs that use this frontend IP.
  required final pulumi.Input<List<SubResourceResponse>> outboundRules,

  /// The private IP address of the IP configuration.
  final pulumi.Input<String?>? privateIPAddress,

  /// The Private IP allocation method.
  final pulumi.Input<String?>? privateIPAllocationMethod,

  /// Gets the provisioning state of the public IP resource. Possible values are: 'Updating', 'Deleting', and 'Failed'.
  final pulumi.Input<String?>? provisioningState,

  /// The reference of the Public IP resource.
  final pulumi.Input<PublicIPAddressInterfaceEndpointResponse?>?
  publicIPAddress,

  /// The reference of the Public IP Prefix resource.
  final pulumi.Input<SubResourceResponse?>? publicIPPrefix,

  /// The reference of the subnet resource.
  final pulumi.Input<SubnetInterfaceEndpointResponse?>? subnet,

  /// A list of availability zones denoting the IP allocated for the resource needs to come from.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'id': ?id,
      'inboundNatPools':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            inboundNatPools,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inboundNatRules':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            inboundNatRules,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancingRules':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            loadBalancingRules,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'outboundRules':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            outboundRules,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateIPAddress': ?privateIPAddress,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'provisioningState': ?provisioningState,
      'publicIPAddress':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressInterfaceEndpointResponse,
            Map<String, dynamic>
          >(publicIPAddress, (value) => value.toMap()),
      'publicIPPrefix':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(publicIPPrefix, (value) => value.toMap()),
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetInterfaceEndpointResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      inboundNatPools: pulumi.decodeInput(
        map['inboundNatPools'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      inboundNatRules: pulumi.decodeInput(
        map['inboundNatRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      loadBalancingRules: pulumi.decodeInput(
        map['loadBalancingRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outboundRules: pulumi.decodeInput(
        map['outboundRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIPAddress: pulumi.decodeOptionalObjectInput(
        map['publicIPAddress'],
        PublicIPAddressInterfaceEndpointResponse.fromMap,
      ),
      publicIPPrefix: pulumi.decodeOptionalObjectInput(
        map['publicIPPrefix'],
        SubResourceResponse.fromMap,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubnetInterfaceEndpointResponse.fromMap,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
