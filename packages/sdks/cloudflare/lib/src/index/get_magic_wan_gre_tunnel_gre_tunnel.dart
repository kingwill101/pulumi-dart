// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_wan_gre_tunnel_gre_tunnel_bgp.dart';
import 'get_magic_wan_gre_tunnel_gre_tunnel_bgp_status.dart';
import 'get_magic_wan_gre_tunnel_gre_tunnel_health_check.dart';

class const GetMagicWanGreTunnelGreTunnel({
  /// True if automatic stateful return routing should be enabled for a tunnel, false otherwise. Requires the `couplerIntegration` account flag to be enabled; requests setting this to `true` without that flag will be rejected.
  required final pulumi.Input<bool> automaticReturnRouting,
  required final pulumi.Input<GetMagicWanGreTunnelGreTunnelBgp> bgp,
  required final pulumi.Input<GetMagicWanGreTunnelGreTunnelBgpStatus> bgpStatus,

  /// The IP address assigned to the Cloudflare side of the GRE tunnel.
  required final pulumi.Input<String> cloudflareGreEndpoint,

  /// The date and time the tunnel was created.
  required final pulumi.Input<String> createdOn,

  /// The IP address assigned to the customer side of the GRE tunnel.
  required final pulumi.Input<String> customerGreEndpoint,

  /// An optional description of the GRE tunnel.
  required final pulumi.Input<String> description,
  required final pulumi.Input<GetMagicWanGreTunnelGreTunnelHealthCheck>
  healthCheck,

  /// Identifier
  required final pulumi.Input<String> id,

  /// A 31-bit prefix (/31 in CIDR notation) supporting two hosts, one for each side of the tunnel. Select the subnet from the following private IP space: 10.0.0.0–10.255.255.255, 172.16.0.0–172.31.255.255, 192.168.0.0–192.168.255.255.
  required final pulumi.Input<String> interfaceAddress,

  /// A 127 bit IPV6 prefix from within the virtual*subnet6 prefix space with the address being the first IP of the subnet and not same as the address of virtual*subnet6. Eg if virtual*subnet6 is 2606:54c1:7:0:a9fe:12d2::/127 , interface*address6 could be 2606:54c1:7:0:a9fe:12d2:1:200/127
  required final pulumi.Input<String> interfaceAddress6,

  /// The date and time the tunnel was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// Maximum Transmission Unit (MTU) in bytes for the GRE tunnel. The minimum value is 576.
  required final pulumi.Input<int> mtu,

  /// The name of the tunnel. The name cannot contain spaces or special characters, must be 15 characters or less, and cannot share a name with another GRE tunnel.
  required final pulumi.Input<String> name,

  /// Time To Live (TTL) in number of hops of the GRE tunnel.
  required final pulumi.Input<int> ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticReturnRouting': automaticReturnRouting,
      'bgp':
          pulumi.Input.mapInputValue<
            GetMagicWanGreTunnelGreTunnelBgp,
            Map<String, dynamic>
          >(bgp, (value) => value.toMap()),
      'bgpStatus':
          pulumi.Input.mapInputValue<
            GetMagicWanGreTunnelGreTunnelBgpStatus,
            Map<String, dynamic>
          >(bgpStatus, (value) => value.toMap()),
      'cloudflareGreEndpoint': cloudflareGreEndpoint,
      'createdOn': createdOn,
      'customerGreEndpoint': customerGreEndpoint,
      'description': description,
      'healthCheck':
          pulumi.Input.mapInputValue<
            GetMagicWanGreTunnelGreTunnelHealthCheck,
            Map<String, dynamic>
          >(healthCheck, (value) => value.toMap()),
      'id': id,
      'interfaceAddress': interfaceAddress,
      'interfaceAddress6': interfaceAddress6,
      'modifiedOn': modifiedOn,
      'mtu': mtu,
      'name': name,
      'ttl': ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticReturnRouting: pulumi.decodeInput(
        map['automaticReturnRouting'],
        pulumi.decodeBool,
      ),
      bgp: pulumi.decodeObjectInput(
        map['bgp'],
        GetMagicWanGreTunnelGreTunnelBgp.fromMap,
      ),
      bgpStatus: pulumi.decodeObjectInput(
        map['bgpStatus'],
        GetMagicWanGreTunnelGreTunnelBgpStatus.fromMap,
      ),
      cloudflareGreEndpoint: pulumi.decodeInput(
        map['cloudflareGreEndpoint'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      customerGreEndpoint: pulumi.decodeInput(
        map['customerGreEndpoint'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      healthCheck: pulumi.decodeObjectInput(
        map['healthCheck'],
        GetMagicWanGreTunnelGreTunnelHealthCheck.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      interfaceAddress: pulumi.decodeInput(
        map['interfaceAddress'],
        pulumi.decodeString,
      ),
      interfaceAddress6: pulumi.decodeInput(
        map['interfaceAddress6'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      mtu: pulumi.decodeInput(map['mtu'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeInt),
    );
  }
}
