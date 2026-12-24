// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_ddos_protection_plan.dart';
import 'virtual_network_encryption.dart';
import 'virtual_network_ip_address_pool.dart';
import 'virtual_network_subnet.dart';

/// Input properties used for looking up and filtering VirtualNetwork resources.
class const VirtualNetworkState({
  /// The address space that is used the virtual network. You can supply more than one address space.
  ///
  /// &gt; **Note:** Exactly one of `addressSpace` or `ipAddressPool` must be specified.
  final pulumi.Input<List<String>?>? addressSpaces,

  /// The BGP community attribute in format `&lt;as-number&gt;:&lt;community-value&gt;`.
  ///
  /// &gt; **NOTE** The `as-number` segment is the Microsoft ASN, which is always `12076` for now.
  final pulumi.Input<String?>? bgpCommunity,

  /// A `ddosProtectionPlan` block as documented below.
  final pulumi.Input<VirtualNetworkDdosProtectionPlan?>? ddosProtectionPlan,

  /// List of IP addresses of DNS servers
  ///
  /// &gt; **NOTE** Since `dnsServers` can be configured both inline and via the separate `azure.network.VirtualNetworkDnsServers` resource, we have to explicitly set it to empty slice (`[]`) to remove it.
  final pulumi.Input<List<String>?>? dnsServers,

  /// Specifies the Edge Zone within the Azure Region where this Virtual Network should exist. Changing this forces a new Virtual Network to be created.
  final pulumi.Input<String?>? edgeZone,

  /// A `encryption` block as defined below.
  final pulumi.Input<VirtualNetworkEncryption?>? encryption,

  /// The flow timeout in minutes for the Virtual Network, which is used to enable connection tracking for intra-VM flows. Possible values are between `4` and `30` minutes.
  final pulumi.Input<int?>? flowTimeoutInMinutes,

  /// The GUID of the Virtual Network.
  final pulumi.Input<String?>? guid,

  /// One or more `ipAddressPool` blocks as defined below. Only one association of each IP type(IPv4 or IPv6) is allowed.
  ///
  /// &gt; **Note:** Exactly one of `addressSpace` or `ipAddressPool` must be specified.
  final pulumi.Input<List<VirtualNetworkIpAddressPool>?>? ipAddressPools,

  /// The location/region where the virtual network is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the virtual network. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Private Endpoint VNet Policies for the Virtual Network. Possible values are `Disabled` and `Basic`. Defaults to `Disabled`.
  final pulumi.Input<String?>? privateEndpointVnetPolicies,

  /// The name of the resource group in which to create the virtual network. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// Can be specified multiple times to define multiple subnets. Each `subnet` block supports fields documented below.
  ///
  /// &gt; **NOTE** Since `subnet` can be configured both inline and via the separate `azure.network.Subnet` resource, we have to explicitly set it to empty slice (`[]`) to remove it.
  final pulumi.Input<List<VirtualNetworkSubnet>?>? subnets,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressSpaces': ?addressSpaces,
      'bgpCommunity': ?bgpCommunity,
      'ddosProtectionPlan':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkDdosProtectionPlan,
            Map<String, dynamic>
          >(ddosProtectionPlan, (value) => value.toMap()),
      'dnsServers': ?dnsServers,
      'edgeZone': ?edgeZone,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'flowTimeoutInMinutes': ?flowTimeoutInMinutes,
      'guid': ?guid,
      'ipAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkIpAddressPool>,
            List<Map<String, dynamic>>
          >(
            ipAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkIpAddressPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': ?name,
      'privateEndpointVnetPolicies': ?privateEndpointVnetPolicies,
      'resourceGroupName': ?resourceGroupName,
      'subnets':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkSubnet>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkSubnet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressSpaces: pulumi.decodeOptionalInput(
        map['addressSpaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bgpCommunity: pulumi.decodeOptionalInput(
        map['bgpCommunity'],
        pulumi.decodeString,
      ),
      ddosProtectionPlan: pulumi.decodeOptionalObjectInput(
        map['ddosProtectionPlan'],
        VirtualNetworkDdosProtectionPlan.fromMap,
      ),
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      edgeZone: pulumi.decodeOptionalInput(
        map['edgeZone'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        VirtualNetworkEncryption.fromMap,
      ),
      flowTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['flowTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      guid: pulumi.decodeOptionalInput(map['guid'], pulumi.decodeString),
      ipAddressPools: pulumi.decodeOptionalInput(
        map['ipAddressPools'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualNetworkIpAddressPool.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateEndpointVnetPolicies: pulumi.decodeOptionalInput(
        map['privateEndpointVnetPolicies'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnets: pulumi.decodeOptionalInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, VirtualNetworkSubnet.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
