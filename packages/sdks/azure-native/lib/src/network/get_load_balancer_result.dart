// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_address_pool_response.dart';
import 'extended_location_response.dart';
import 'frontend_ipconfiguration_response.dart';
import 'inbound_nat_pool_response.dart';
import 'inbound_nat_rule_response.dart';
import 'load_balancer_sku_response.dart';
import 'load_balancing_rule_response.dart';
import 'outbound_rule_response.dart';
import 'probe_response.dart';

/// Result data returned by getLoadBalancer.
class const GetLoadBalancerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Collection of backend address pools used by a load balancer.
  final List<BackendAddressPoolResponse>? backendAddressPools,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// The extended location of the load balancer.
  final ExtendedLocationResponse? extendedLocation,

  /// Object representing the frontend IPs to be used for the load balancer.
  final List<FrontendIPConfigurationResponse>? frontendIPConfigurations,

  /// Resource ID.
  final String? id,

  /// Defines an external port range for inbound NAT to a single backend port on NICs associated with a load balancer. Inbound NAT rules are created automatically for each NIC associated with the Load Balancer using an external port from this range. Defining an Inbound NAT pool on your Load Balancer is mutually exclusive with defining inbound NAT rules. Inbound NAT pools are referenced from virtual machine scale sets. NICs that are associated with individual virtual machines cannot reference an inbound NAT pool. They have to reference individual inbound NAT rules.
  final List<InboundNatPoolResponse>? inboundNatPools,

  /// Collection of inbound NAT Rules used by a load balancer. Defining inbound NAT rules on your load balancer is mutually exclusive with defining an inbound NAT pool. Inbound NAT pools are referenced from virtual machine scale sets. NICs that are associated with individual virtual machines cannot reference an Inbound NAT pool. They have to reference individual inbound NAT rules.
  final List<InboundNatRuleResponse>? inboundNatRules,

  /// Object collection representing the load balancing rules Gets the provisioning.
  final List<LoadBalancingRuleResponse>? loadBalancingRules,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The outbound rules.
  final List<OutboundRuleResponse>? outboundRules,

  /// Collection of probe objects used in the load balancer.
  final List<ProbeResponse>? probes,

  /// The provisioning state of the load balancer resource.
  final String? provisioningState,

  /// The resource GUID property of the load balancer resource.
  final String? resourceGuid,

  /// The load balancer SKU.
  final LoadBalancerSkuResponse? sku,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'backendAddressPools': ?switch (backendAddressPools) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            BackendAddressPoolResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'frontendIPConfigurations': ?switch (frontendIPConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            FrontendIPConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'inboundNatPools': ?switch (inboundNatPools) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<InboundNatPoolResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'inboundNatRules': ?switch (inboundNatRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<InboundNatRuleResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'loadBalancingRules': ?switch (loadBalancingRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            LoadBalancingRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'outboundRules': ?switch (outboundRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<OutboundRuleResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'probes': ?switch (probes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ProbeResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'sku': ?sku?.toMap(),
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
      backendAddressPools: pulumi.decodeOptional(
        map['backendAddressPools'],
        (value) =>
            pulumi.decodeObjectList(value, BackendAddressPoolResponse.fromMap),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      frontendIPConfigurations: pulumi.decodeOptional(
        map['frontendIPConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontendIPConfigurationResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inboundNatPools: pulumi.decodeOptional(
        map['inboundNatPools'],
        (value) =>
            pulumi.decodeObjectList(value, InboundNatPoolResponse.fromMap),
      ),
      inboundNatRules: pulumi.decodeOptional(
        map['inboundNatRules'],
        (value) =>
            pulumi.decodeObjectList(value, InboundNatRuleResponse.fromMap),
      ),
      loadBalancingRules: pulumi.decodeOptional(
        map['loadBalancingRules'],
        (value) =>
            pulumi.decodeObjectList(value, LoadBalancingRuleResponse.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outboundRules: pulumi.decodeOptional(
        map['outboundRules'],
        (value) => pulumi.decodeObjectList(value, OutboundRuleResponse.fromMap),
      ),
      probes: pulumi.decodeOptional(
        map['probes'],
        (value) => pulumi.decodeObjectList(value, ProbeResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        LoadBalancerSkuResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
