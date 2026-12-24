// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_address_pool.dart';
import 'extended_location.dart';
import 'frontend_ipconfiguration.dart';
import 'inbound_nat_pool.dart';
import 'inbound_nat_rule.dart';
import 'load_balancer_sku.dart';
import 'load_balancing_rule.dart';
import 'outbound_rule.dart';
import 'probe.dart';

/// {@template pulumi_network_load_balancer_args_doc}
/// The set of arguments for LoadBalancer.
/// {@endtemplate}
/// {@macro pulumi_network_load_balancer_args_doc}
class const LoadBalancerArgs({
  /// Collection of backend address pools used by a load balancer.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<BackendAddressPool>?>? backendAddressPools,

  /// The extended location of the load balancer.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Object representing the frontend IPs to be used for the load balancer.
  final pulumi.Input<List<FrontendIPConfiguration>?>? frontendIPConfigurations,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Defines an external port range for inbound NAT to a single backend port on NICs associated with a load balancer. Inbound NAT rules are created automatically for each NIC associated with the Load Balancer using an external port from this range. Defining an Inbound NAT pool on your Load Balancer is mutually exclusive with defining inbound NAT rules. Inbound NAT pools are referenced from virtual machine scale sets. NICs that are associated with individual virtual machines cannot reference an inbound NAT pool. They have to reference individual inbound NAT rules.
  final pulumi.Input<List<InboundNatPool>?>? inboundNatPools,

  /// Collection of inbound NAT Rules used by a load balancer. Defining inbound NAT rules on your load balancer is mutually exclusive with defining an inbound NAT pool. Inbound NAT pools are referenced from virtual machine scale sets. NICs that are associated with individual virtual machines cannot reference an Inbound NAT pool. They have to reference individual inbound NAT rules.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<InboundNatRule>?>? inboundNatRules,

  /// The name of the load balancer.
  final pulumi.Input<String?>? loadBalancerName,

  /// Object collection representing the load balancing rules Gets the provisioning.
  final pulumi.Input<List<LoadBalancingRule>?>? loadBalancingRules,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The outbound rules.
  final pulumi.Input<List<OutboundRule>?>? outboundRules,

  /// Collection of probe objects used in the load balancer.
  final pulumi.Input<List<Probe>?>? probes,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The load balancer SKU.
  final pulumi.Input<LoadBalancerSku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendAddressPool>,
            List<Map<String, dynamic>>
          >(
            backendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  BackendAddressPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'frontendIPConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<FrontendIPConfiguration>,
            List<Map<String, dynamic>>
          >(
            frontendIPConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  FrontendIPConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'inboundNatPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<InboundNatPool>,
            List<Map<String, dynamic>>
          >(
            inboundNatPools,
            (value) =>
                pulumi.Input.encodeList<InboundNatPool, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'inboundNatRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<InboundNatRule>,
            List<Map<String, dynamic>>
          >(
            inboundNatRules,
            (value) =>
                pulumi.Input.encodeList<InboundNatRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'loadBalancerName': ?loadBalancerName,
      'loadBalancingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LoadBalancingRule>,
            List<Map<String, dynamic>>
          >(
            loadBalancingRules,
            (value) =>
                pulumi.Input.encodeList<
                  LoadBalancingRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'outboundRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<OutboundRule>,
            List<Map<String, dynamic>>
          >(
            outboundRules,
            (value) =>
                pulumi.Input.encodeList<OutboundRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'probes':
          ?pulumi.Input.mapOptionalInputValue<
            List<Probe>,
            List<Map<String, dynamic>>
          >(
            probes,
            (value) => pulumi.Input.encodeList<Probe, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPools: pulumi.decodeOptionalInput(
        map['backendAddressPools'],
        (value) => pulumi.decodeObjectList(value, BackendAddressPool.fromMap),
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      frontendIPConfigurations: pulumi.decodeOptionalInput(
        map['frontendIPConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, FrontendIPConfiguration.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      inboundNatPools: pulumi.decodeOptionalInput(
        map['inboundNatPools'],
        (value) => pulumi.decodeObjectList(value, InboundNatPool.fromMap),
      ),
      inboundNatRules: pulumi.decodeOptionalInput(
        map['inboundNatRules'],
        (value) => pulumi.decodeObjectList(value, InboundNatRule.fromMap),
      ),
      loadBalancerName: pulumi.decodeOptionalInput(
        map['loadBalancerName'],
        pulumi.decodeString,
      ),
      loadBalancingRules: pulumi.decodeOptionalInput(
        map['loadBalancingRules'],
        (value) => pulumi.decodeObjectList(value, LoadBalancingRule.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      outboundRules: pulumi.decodeOptionalInput(
        map['outboundRules'],
        (value) => pulumi.decodeObjectList(value, OutboundRule.fromMap),
      ),
      probes: pulumi.decodeOptionalInput(
        map['probes'],
        (value) => pulumi.decodeObjectList(value, Probe.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        LoadBalancerSku.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
