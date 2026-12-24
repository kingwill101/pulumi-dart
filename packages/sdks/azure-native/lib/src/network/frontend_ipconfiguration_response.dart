// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'public_ipaddress_response.dart';
import 'sub_resource_response.dart';
import 'subnet_response.dart';

/// Frontend IP address of the load balancer.
class const FrontendIPConfigurationResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// The reference to gateway load balancer frontend IP.
  final pulumi.Input<SubResourceResponse?>? gatewayLoadBalancer,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// An array of references to inbound pools that use this frontend IP.
  required final pulumi.Input<List<SubResourceResponse>> inboundNatPools,

  /// An array of references to inbound rules that use this frontend IP.
  required final pulumi.Input<List<SubResourceResponse>> inboundNatRules,

  /// An array of references to load balancing rules that use this frontend IP.
  required final pulumi.Input<List<SubResourceResponse>> loadBalancingRules,

  /// The name of the resource that is unique within the set of frontend IP configurations used by the load balancer. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// An array of references to outbound rules that use this frontend IP.
  required final pulumi.Input<List<SubResourceResponse>> outboundRules,

  /// The private IP address of the IP configuration.
  final pulumi.Input<String?>? privateIPAddress,

  /// Whether the specific ipconfiguration is IPv4 or IPv6. Default is taken as IPv4.
  final pulumi.Input<String?>? privateIPAddressVersion,

  /// The Private IP allocation method.
  final pulumi.Input<String?>? privateIPAllocationMethod,

  /// The provisioning state of the frontend IP configuration resource.
  required final pulumi.Input<String> provisioningState,

  /// The reference to the Public IP resource.
  final pulumi.Input<PublicIPAddressResponse?>? publicIPAddress,

  /// The reference to the Public IP Prefix resource.
  final pulumi.Input<SubResourceResponse?>? publicIPPrefix,

  /// The reference to the subnet resource.
  final pulumi.Input<SubnetResponse?>? subnet,

  /// Type of the resource.
  required final pulumi.Input<String> type,

  /// A list of availability zones denoting the IP allocated for the resource needs to come from.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'gatewayLoadBalancer':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(gatewayLoadBalancer, (value) => value.toMap()),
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
      'privateIPAddressVersion': ?privateIPAddressVersion,
      'privateIPAllocationMethod': ?privateIPAllocationMethod,
      'provisioningState': provisioningState,
      'publicIPAddress':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressResponse,
            Map<String, dynamic>
          >(publicIPAddress, (value) => value.toMap()),
      'publicIPPrefix':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(publicIPPrefix, (value) => value.toMap()),
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
      'type': type,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      gatewayLoadBalancer: pulumi.decodeOptionalObjectInput(
        map['gatewayLoadBalancer'],
        SubResourceResponse.fromMap,
      ),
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
      privateIPAddressVersion: pulumi.decodeOptionalInput(
        map['privateIPAddressVersion'],
        pulumi.decodeString,
      ),
      privateIPAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIPAllocationMethod'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIPAddress: pulumi.decodeOptionalObjectInput(
        map['publicIPAddress'],
        PublicIPAddressResponse.fromMap,
      ),
      publicIPPrefix: pulumi.decodeOptionalObjectInput(
        map['publicIPPrefix'],
        SubResourceResponse.fromMap,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubnetResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
