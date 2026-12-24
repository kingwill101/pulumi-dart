// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_bandwidth.dart';
import 'network_bridge.dart';
import 'network_dns.dart';
import 'network_dnsmasq_options.dart';
import 'network_domain.dart';
import 'network_forward.dart';
import 'network_ip.dart';
import 'network_mac.dart';
import 'network_metadata.dart';
import 'network_mtu.dart';
import 'network_port_group.dart';
import 'network_port_options.dart';
import 'network_route.dart';
import 'network_virtual_port.dart';
import 'network_vlan.dart';

/// Input properties used for looking up and filtering Network resources.
class const NetworkState({
  /// Whether the network should be started automatically when the host boots
  final pulumi.Input<bool?>? autostart,

  /// Configures the bandwidth settings for the virtual network, specifying what limits are applied to data transport.
  final pulumi.Input<NetworkBandwidth?>? bandwidth,
  final pulumi.Input<NetworkBridge?>? bridge,

  /// DNS configuration for the network
  final pulumi.Input<NetworkDns?>? dns,
  final pulumi.Input<NetworkDnsmasqOptions?>? dnsmasqOptions,

  /// Configures the domain associated with the network.
  final pulumi.Input<NetworkDomain?>? domain,

  /// Network forwarding mode configuration
  final pulumi.Input<NetworkForward?>? forward,

  /// IP address configuration for the network
  final pulumi.Input<List<NetworkIp>?>? ips,

  /// Controls whether the network provides IPv6 support, as a boolean-like flag (`yes` or `no`).
  ///
  /// See: &lt;https://libvirt.org/formatnetwork.html#general-metadata&gt;
  final pulumi.Input<String?>? ipv6,

  /// Enables configuring a fixed MAC address for the network bridge device.
  final pulumi.Input<NetworkMac?>? mac,

  /// Provides an arbitrary metadata container for the virtual network, typically used by higher-level tools; content is user-defined XML.
  final pulumi.Input<NetworkMetadata?>? metadata,

  /// Configures an MTU definition block for the virtual network; include this block only when you need to override the default MTU.
  final pulumi.Input<NetworkMtu?>? mtu,

  /// Specifies the name of the network configuration.
  final pulumi.Input<String?>? name,

  /// Defines one or more port groups that classify guest connections on this network, each with its own settings such as virtual port parameters or QoS.
  ///
  /// See: &lt;https://libvirt.org/formatnetwork.html#portgroups&gt;
  final pulumi.Input<List<NetworkPortGroup>?>? portGroups,

  /// Configures default per-port options for this virtual network, such as isolating traffic between guests connected to the same network.
  final pulumi.Input<NetworkPortOptions?>? portOptions,

  /// Configures one or more static routes associated with this virtual network, informing the host about networks reachable via guests.
  ///
  /// See: &lt;https://libvirt.org/formatnetwork.html#static-routes&gt;
  final pulumi.Input<List<NetworkRoute>?>? routes,

  /// Controls whether the network as a whole trusts guests' receive-side filtering settings, corresponding to the yes/no trustGuestRxFilters flag on the network definition.
  ///
  /// See: &lt;https://libvirt.org/formatnetwork.html#general-metadata&gt;
  final pulumi.Input<String?>? trustGuestRxFilters,

  /// Exposes the network's UUID as assigned by libvirt; this is read-only and computed, and uniquely identifies the virtual network on the host.
  ///
  /// See: &lt;https://libvirt.org/formatnetwork.html#general-metadata&gt;
  final pulumi.Input<String?>? uuid,

  /// Configures virtual port profile information for this port group, enabling integration with external network switching or SDN systems.
  final pulumi.Input<NetworkVirtualPort?>? virtualPort,

  /// Configures VLAN tagging behavior for this portgroup, allowing one or more VLAN tags to be applied to guest connections when the underlying network supports VLAN offload.
  final pulumi.Input<NetworkVlan?>? vlan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autostart': ?autostart,
      'bandwidth':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkBandwidth,
            Map<String, dynamic>
          >(bandwidth, (value) => value.toMap()),
      'bridge':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkBridge,
            Map<String, dynamic>
          >(bridge, (value) => value.toMap()),
      'dns':
          ?pulumi.Input.mapOptionalInputValue<NetworkDns, Map<String, dynamic>>(
            dns,
            (value) => value.toMap(),
          ),
      'dnsmasqOptions':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkDnsmasqOptions,
            Map<String, dynamic>
          >(dnsmasqOptions, (value) => value.toMap()),
      'domain':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkDomain,
            Map<String, dynamic>
          >(domain, (value) => value.toMap()),
      'forward':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkForward,
            Map<String, dynamic>
          >(forward, (value) => value.toMap()),
      'ips':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkIp>,
            List<Map<String, dynamic>>
          >(
            ips,
            (value) => pulumi.Input.encodeList<NetworkIp, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'ipv6': ?ipv6,
      'mac':
          ?pulumi.Input.mapOptionalInputValue<NetworkMac, Map<String, dynamic>>(
            mac,
            (value) => value.toMap(),
          ),
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkMetadata,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'mtu':
          ?pulumi.Input.mapOptionalInputValue<NetworkMtu, Map<String, dynamic>>(
            mtu,
            (value) => value.toMap(),
          ),
      'name': ?name,
      'portGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkPortGroup>,
            List<Map<String, dynamic>>
          >(
            portGroups,
            (value) =>
                pulumi.Input.encodeList<NetworkPortGroup, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'portOptions':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPortOptions,
            Map<String, dynamic>
          >(portOptions, (value) => value.toMap()),
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<NetworkRoute, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'trustGuestRxFilters': ?trustGuestRxFilters,
      'uuid': ?uuid,
      'virtualPort':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkVirtualPort,
            Map<String, dynamic>
          >(virtualPort, (value) => value.toMap()),
      'vlan':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkVlan,
            Map<String, dynamic>
          >(vlan, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autostart: pulumi.decodeOptionalInput(
        map['autostart'],
        pulumi.decodeBool,
      ),
      bandwidth: pulumi.decodeOptionalObjectInput(
        map['bandwidth'],
        NetworkBandwidth.fromMap,
      ),
      bridge: pulumi.decodeOptionalObjectInput(
        map['bridge'],
        NetworkBridge.fromMap,
      ),
      dns: pulumi.decodeOptionalObjectInput(map['dns'], NetworkDns.fromMap),
      dnsmasqOptions: pulumi.decodeOptionalObjectInput(
        map['dnsmasqOptions'],
        NetworkDnsmasqOptions.fromMap,
      ),
      domain: pulumi.decodeOptionalObjectInput(
        map['domain'],
        NetworkDomain.fromMap,
      ),
      forward: pulumi.decodeOptionalObjectInput(
        map['forward'],
        NetworkForward.fromMap,
      ),
      ips: pulumi.decodeOptionalInput(
        map['ips'],
        (value) => pulumi.decodeObjectList(value, NetworkIp.fromMap),
      ),
      ipv6: pulumi.decodeOptionalInput(map['ipv6'], pulumi.decodeString),
      mac: pulumi.decodeOptionalObjectInput(map['mac'], NetworkMac.fromMap),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        NetworkMetadata.fromMap,
      ),
      mtu: pulumi.decodeOptionalObjectInput(map['mtu'], NetworkMtu.fromMap),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      portGroups: pulumi.decodeOptionalInput(
        map['portGroups'],
        (value) => pulumi.decodeObjectList(value, NetworkPortGroup.fromMap),
      ),
      portOptions: pulumi.decodeOptionalObjectInput(
        map['portOptions'],
        NetworkPortOptions.fromMap,
      ),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, NetworkRoute.fromMap),
      ),
      trustGuestRxFilters: pulumi.decodeOptionalInput(
        map['trustGuestRxFilters'],
        pulumi.decodeString,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
      virtualPort: pulumi.decodeOptionalObjectInput(
        map['virtualPort'],
        NetworkVirtualPort.fromMap,
      ),
      vlan: pulumi.decodeOptionalObjectInput(map['vlan'], NetworkVlan.fromMap),
    );
  }
}
