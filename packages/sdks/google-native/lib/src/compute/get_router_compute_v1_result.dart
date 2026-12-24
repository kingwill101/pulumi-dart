// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'router_bgp_peer_response_compute_v1.dart';
import 'router_bgp_response_compute_v1.dart';
import 'router_interface_response_compute_v1.dart';
import 'router_md5_authentication_key_response_compute_v1.dart';
import 'router_nat_response_compute_v1.dart';

/// Result data returned by getRouter.
class const GetRouterComputeV1Result({
  /// BGP information specific to this router.
  final RouterBgpResponseComputeV1? bgp,

  /// BGP information that must be configured into the routing stack to establish BGP peering. This information must specify the peer ASN and either the interface name, IP address, or peer IP address. Please refer to RFC4273.
  final List<RouterBgpPeerResponseComputeV1>? bgpPeers,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this property when you create the resource.
  final String? description,

  /// Indicates if a router is dedicated for use with encrypted VLAN attachments (interconnectAttachments).
  final bool? encryptedInterconnectRouter,

  /// Router interfaces. To create a BGP peer that uses a router interface, the interface must have one of the following fields specified: - linkedVpnTunnel - linkedInterconnectAttachment - subnetwork You can create a router interface without any of these fields specified. However, you cannot create a BGP peer that uses that interface.
  final List<RouterInterfaceResponseComputeV1>? interfaces,

  /// Type of resource. Always compute#router for routers.
  final String? kind,

  /// Keys used for MD5 authentication.
  final List<RouterMd5AuthenticationKeyResponseComputeV1>?
  md5AuthenticationKeys,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// A list of NAT services created in this router.
  final List<RouterNatResponseComputeV1>? nats,

  /// URI of the network to which this router belongs.
  final String? network,

  /// URI of the region where the router resides. You must specify this field as part of the HTTP request URL. It is not settable as a field in the request body.
  final String? region,

  /// Server-defined URL for the resource.
  final String? selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgp': ?bgp?.toMap(),
      'bgpPeers': ?switch (bgpPeers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RouterBgpPeerResponseComputeV1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'encryptedInterconnectRouter': ?encryptedInterconnectRouter,
      'interfaces': ?switch (interfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RouterInterfaceResponseComputeV1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kind': ?kind,
      'md5AuthenticationKeys': ?switch (md5AuthenticationKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RouterMd5AuthenticationKeyResponseComputeV1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'nats': ?switch (nats) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RouterNatResponseComputeV1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'network': ?network,
      'region': ?region,
      'selfLink': ?selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgp: pulumi.decodeNullableObject(
        map['bgp'],
        RouterBgpResponseComputeV1.fromMap,
      ),
      bgpPeers: pulumi.decodeOptional(
        map['bgpPeers'],
        (value) => pulumi.decodeObjectList(
          value,
          RouterBgpPeerResponseComputeV1.fromMap,
        ),
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      encryptedInterconnectRouter: pulumi.decodeOptional(
        map['encryptedInterconnectRouter'],
        pulumi.decodeBool,
      ),
      interfaces: pulumi.decodeOptional(
        map['interfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          RouterInterfaceResponseComputeV1.fromMap,
        ),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      md5AuthenticationKeys: pulumi.decodeOptional(
        map['md5AuthenticationKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          RouterMd5AuthenticationKeyResponseComputeV1.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nats: pulumi.decodeOptional(
        map['nats'],
        (value) =>
            pulumi.decodeObjectList(value, RouterNatResponseComputeV1.fromMap),
      ),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
    );
  }
}
