// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_network_acl_private_endpoint.dart';
import 'service_network_acl_public_network.dart';

/// {@template pulumi_signalr_service_network_acl_service_network_acl_args_doc}
/// The set of arguments for ServiceNetworkAcl.
/// {@endtemplate}
/// {@macro pulumi_signalr_service_network_acl_service_network_acl_args_doc}
class const ServiceNetworkAclArgs({
  /// The default action to control the network access when no other rule matches. Possible values are `Allow` and `Deny`.
  required final pulumi.Input<String> defaultAction,

  /// A `privateEndpoint` block as defined below.
  final pulumi.Input<List<ServiceNetworkAclPrivateEndpoint>?>? privateEndpoints,

  /// A `publicNetwork` block as defined below.
  required final pulumi.Input<ServiceNetworkAclPublicNetwork> publicNetwork,

  /// The ID of the SignalR service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> signalrServiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': defaultAction,
      'privateEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceNetworkAclPrivateEndpoint>,
            List<Map<String, dynamic>>
          >(
            privateEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceNetworkAclPrivateEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicNetwork':
          pulumi.Input.mapInputValue<
            ServiceNetworkAclPublicNetwork,
            Map<String, dynamic>
          >(publicNetwork, (value) => value.toMap()),
      'signalrServiceId': signalrServiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      privateEndpoints: pulumi.decodeOptionalInput(
        map['privateEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceNetworkAclPrivateEndpoint.fromMap,
        ),
      ),
      publicNetwork: pulumi.decodeObjectInput(
        map['publicNetwork'],
        ServiceNetworkAclPublicNetwork.fromMap,
      ),
      signalrServiceId: pulumi.decodeInput(
        map['signalrServiceId'],
        pulumi.decodeString,
      ),
    );
  }
}
