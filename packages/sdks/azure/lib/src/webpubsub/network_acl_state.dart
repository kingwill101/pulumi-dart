// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_acl_private_endpoint.dart';
import 'network_acl_public_network.dart';

/// Input properties used for looking up and filtering NetworkAcl resources.
class const NetworkAclState({
  /// The default action to control the network access when no other rule matches. Possible values are `Allow` and `Deny`. Defaults to `Deny`.
  final pulumi.Input<String?>? defaultAction,

  /// A `privateEndpoint` block as defined below.
  final pulumi.Input<List<NetworkAclPrivateEndpoint>?>? privateEndpoints,

  /// A `publicNetwork` block as defined below.
  final pulumi.Input<NetworkAclPublicNetwork?>? publicNetwork,

  /// The ID of the Web Pubsub service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? webPubsubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': ?defaultAction,
      'privateEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkAclPrivateEndpoint>,
            List<Map<String, dynamic>>
          >(
            privateEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkAclPrivateEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkAclPublicNetwork,
            Map<String, dynamic>
          >(publicNetwork, (value) => value.toMap()),
      'webPubsubId': ?webPubsubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      privateEndpoints: pulumi.decodeOptionalInput(
        map['privateEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkAclPrivateEndpoint.fromMap),
      ),
      publicNetwork: pulumi.decodeOptionalObjectInput(
        map['publicNetwork'],
        NetworkAclPublicNetwork.fromMap,
      ),
      webPubsubId: pulumi.decodeOptionalInput(
        map['webPubsubId'],
        pulumi.decodeString,
      ),
    );
  }
}
