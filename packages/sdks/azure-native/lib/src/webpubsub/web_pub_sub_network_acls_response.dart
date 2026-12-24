// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iprule_response.dart';
import 'network_aclresponse.dart';
import 'private_endpoint_aclresponse.dart';

/// Network ACLs for the resource
class const WebPubSubNetworkACLsResponse({
  /// Azure Networking ACL Action.
  final pulumi.Input<String?>? defaultAction,

  /// IP rules for filtering public traffic
  final pulumi.Input<List<IPRuleResponse>?>? ipRules,

  /// ACLs for requests from private endpoints
  final pulumi.Input<List<PrivateEndpointACLResponse>?>? privateEndpoints,

  /// Network ACL
  final pulumi.Input<NetworkACLResponse?>? publicNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': ?defaultAction,
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPRuleResponse>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) =>
                pulumi.Input.encodeList<IPRuleResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'privateEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateEndpointACLResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointACLResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkACLResponse,
            Map<String, dynamic>
          >(publicNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(value, IPRuleResponse.fromMap),
      ),
      privateEndpoints: pulumi.decodeOptionalInput(
        map['privateEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, PrivateEndpointACLResponse.fromMap),
      ),
      publicNetwork: pulumi.decodeOptionalObjectInput(
        map['publicNetwork'],
        NetworkACLResponse.fromMap,
      ),
    );
  }
}
