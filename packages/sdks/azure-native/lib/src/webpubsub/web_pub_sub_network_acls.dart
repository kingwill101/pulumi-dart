// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iprule.dart';
import 'network_acl.dart';
import 'private_endpoint_acl.dart';

/// Network ACLs for the resource
class const WebPubSubNetworkACLs({
  /// Azure Networking ACL Action.
  final pulumi.Input<dynamic>? defaultAction,

  /// IP rules for filtering public traffic
  final pulumi.Input<List<IPRule>?>? ipRules,

  /// ACLs for requests from private endpoints
  final pulumi.Input<List<PrivateEndpointACL>?>? privateEndpoints,

  /// Network ACL
  final pulumi.Input<NetworkACL?>? publicNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': ?defaultAction,
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPRule>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) => pulumi.Input.encodeList<IPRule, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'privateEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateEndpointACL>,
            List<Map<String, dynamic>>
          >(
            privateEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointACL,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicNetwork':
          ?pulumi.Input.mapOptionalInputValue<NetworkACL, Map<String, dynamic>>(
            publicNetwork,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        (value) => value,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(value, IPRule.fromMap),
      ),
      privateEndpoints: pulumi.decodeOptionalInput(
        map['privateEndpoints'],
        (value) => pulumi.decodeObjectList(value, PrivateEndpointACL.fromMap),
      ),
      publicNetwork: pulumi.decodeOptionalObjectInput(
        map['publicNetwork'],
        NetworkACL.fromMap,
      ),
    );
  }
}
