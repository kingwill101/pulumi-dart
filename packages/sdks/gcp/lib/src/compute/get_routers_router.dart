// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_routers_router_bgp.dart';
import 'get_routers_router_bgp_peer.dart';
import 'get_routers_router_interface.dart';
import 'get_routers_router_md5_authentication_key.dart';
import 'get_routers_router_nat.dart';

class const GetRoutersRouter({
  required final pulumi.Input<List<GetRoutersRouterBgpPeer>> bgpPeers,
  required final pulumi.Input<List<GetRoutersRouterBgp>> bgps,
  required final pulumi.Input<String> creationTimestamp,
  required final pulumi.Input<String> description,
  required final pulumi.Input<bool> encryptedInterconnectRouter,
  required final pulumi.Input<List<GetRoutersRouterInterface>> interfaces,
  required final pulumi.Input<List<GetRoutersRouterMd5AuthenticationKey>>
  md5AuthenticationKeys,
  required final pulumi.Input<String> name,
  required final pulumi.Input<List<GetRoutersRouterNat>> nats,
  required final pulumi.Input<String> network,
  required final pulumi.Input<String> selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpPeers':
          pulumi.Input.mapInputValue<
            List<GetRoutersRouterBgpPeer>,
            List<Map<String, dynamic>>
          >(
            bgpPeers,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoutersRouterBgpPeer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bgps':
          pulumi.Input.mapInputValue<
            List<GetRoutersRouterBgp>,
            List<Map<String, dynamic>>
          >(
            bgps,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoutersRouterBgp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'creationTimestamp': creationTimestamp,
      'description': description,
      'encryptedInterconnectRouter': encryptedInterconnectRouter,
      'interfaces':
          pulumi.Input.mapInputValue<
            List<GetRoutersRouterInterface>,
            List<Map<String, dynamic>>
          >(
            interfaces,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoutersRouterInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'md5AuthenticationKeys':
          pulumi.Input.mapInputValue<
            List<GetRoutersRouterMd5AuthenticationKey>,
            List<Map<String, dynamic>>
          >(
            md5AuthenticationKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoutersRouterMd5AuthenticationKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'nats':
          pulumi.Input.mapInputValue<
            List<GetRoutersRouterNat>,
            List<Map<String, dynamic>>
          >(
            nats,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoutersRouterNat,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'network': network,
      'selfLink': selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpPeers: pulumi.decodeInput(
        map['bgpPeers'],
        (value) =>
            pulumi.decodeObjectList(value, GetRoutersRouterBgpPeer.fromMap),
      ),
      bgps: pulumi.decodeInput(
        map['bgps'],
        (value) => pulumi.decodeObjectList(value, GetRoutersRouterBgp.fromMap),
      ),
      creationTimestamp: pulumi.decodeInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      encryptedInterconnectRouter: pulumi.decodeInput(
        map['encryptedInterconnectRouter'],
        pulumi.decodeBool,
      ),
      interfaces: pulumi.decodeInput(
        map['interfaces'],
        (value) =>
            pulumi.decodeObjectList(value, GetRoutersRouterInterface.fromMap),
      ),
      md5AuthenticationKeys: pulumi.decodeInput(
        map['md5AuthenticationKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoutersRouterMd5AuthenticationKey.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nats: pulumi.decodeInput(
        map['nats'],
        (value) => pulumi.decodeObjectList(value, GetRoutersRouterNat.fromMap),
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
    );
  }
}
