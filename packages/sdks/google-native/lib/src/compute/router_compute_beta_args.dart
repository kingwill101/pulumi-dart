// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'router_bgp_compute_beta.dart';
import 'router_bgp_peer_compute_beta.dart';
import 'router_interface_compute_beta.dart';
import 'router_md5_authentication_key_compute_beta.dart';
import 'router_nat_compute_beta.dart';

/// {@template pulumi_compute_beta_router_compute_beta_args_doc}
/// The set of arguments for Router.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_router_compute_beta_args_doc}
class const RouterComputeBetaArgs({
  /// BGP information specific to this router.
  final pulumi.Input<RouterBgpComputeBeta?>? bgp,

  /// BGP information that must be configured into the routing stack to establish BGP peering. This information must specify the peer ASN and either the interface name, IP address, or peer IP address. Please refer to RFC4273.
  final pulumi.Input<List<RouterBgpPeerComputeBeta>?>? bgpPeers,

  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// Indicates if a router is dedicated for use with encrypted VLAN attachments (interconnectAttachments).
  final pulumi.Input<bool?>? encryptedInterconnectRouter,

  /// Router interfaces. To create a BGP peer that uses a router interface, the interface must have one of the following fields specified: - linkedVpnTunnel - linkedInterconnectAttachment - subnetwork You can create a router interface without any of these fields specified. However, you cannot create a BGP peer that uses that interface.
  final pulumi.Input<List<RouterInterfaceComputeBeta>?>? interfaces,

  /// Keys used for MD5 authentication.
  final pulumi.Input<List<RouterMd5AuthenticationKeyComputeBeta>?>?
  md5AuthenticationKeys,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// A list of NAT services created in this router.
  final pulumi.Input<List<RouterNatComputeBeta>?>? nats,

  /// URI of the network to which this router belongs.
  final pulumi.Input<String?>? network,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> region,

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgp':
          ?pulumi.Input.mapOptionalInputValue<
            RouterBgpComputeBeta,
            Map<String, dynamic>
          >(bgp, (value) => value.toMap()),
      'bgpPeers':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouterBgpPeerComputeBeta>,
            List<Map<String, dynamic>>
          >(
            bgpPeers,
            (value) =>
                pulumi.Input.encodeList<
                  RouterBgpPeerComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'encryptedInterconnectRouter': ?encryptedInterconnectRouter,
      'interfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouterInterfaceComputeBeta>,
            List<Map<String, dynamic>>
          >(
            interfaces,
            (value) =>
                pulumi.Input.encodeList<
                  RouterInterfaceComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'md5AuthenticationKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouterMd5AuthenticationKeyComputeBeta>,
            List<Map<String, dynamic>>
          >(
            md5AuthenticationKeys,
            (value) =>
                pulumi.Input.encodeList<
                  RouterMd5AuthenticationKeyComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'nats':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouterNatComputeBeta>,
            List<Map<String, dynamic>>
          >(
            nats,
            (value) =>
                pulumi.Input.encodeList<
                  RouterNatComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'network': ?network,
      'project': ?project,
      'region': region,
      'requestId': ?requestId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgp: pulumi.decodeOptionalObjectInput(
        map['bgp'],
        RouterBgpComputeBeta.fromMap,
      ),
      bgpPeers: pulumi.decodeOptionalInput(
        map['bgpPeers'],
        (value) =>
            pulumi.decodeObjectList(value, RouterBgpPeerComputeBeta.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptedInterconnectRouter: pulumi.decodeOptionalInput(
        map['encryptedInterconnectRouter'],
        pulumi.decodeBool,
      ),
      interfaces: pulumi.decodeOptionalInput(
        map['interfaces'],
        (value) =>
            pulumi.decodeObjectList(value, RouterInterfaceComputeBeta.fromMap),
      ),
      md5AuthenticationKeys: pulumi.decodeOptionalInput(
        map['md5AuthenticationKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          RouterMd5AuthenticationKeyComputeBeta.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nats: pulumi.decodeOptionalInput(
        map['nats'],
        (value) => pulumi.decodeObjectList(value, RouterNatComputeBeta.fromMap),
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
    );
  }
}
