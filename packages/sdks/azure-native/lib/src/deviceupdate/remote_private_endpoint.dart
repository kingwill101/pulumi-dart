// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_link_service_connection.dart';
import 'private_link_service_proxy.dart';

/// Remote private endpoint details.
class const RemotePrivateEndpoint({
  /// Remote endpoint resource ID.
  final pulumi.Input<String?>? id,

  /// Original resource ID needed by Microsoft.Network.
  final pulumi.Input<String?>? immutableResourceId,

  /// Original subscription ID needed by Microsoft.Network.
  final pulumi.Input<String?>? immutableSubscriptionId,

  /// ARM location of the remote private endpoint.
  final pulumi.Input<String?>? location,

  /// List of private link service connections that need manual approval.
  final pulumi.Input<List<PrivateLinkServiceConnection>?>?
  manualPrivateLinkServiceConnections,

  /// List of automatically approved private link service connections.
  final pulumi.Input<List<PrivateLinkServiceConnection>?>?
  privateLinkServiceConnections,

  /// List of private link service proxies.
  final pulumi.Input<List<PrivateLinkServiceProxy>?>? privateLinkServiceProxies,

  /// Virtual network traffic tag.
  final pulumi.Input<String?>? vnetTrafficTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'immutableResourceId': ?immutableResourceId,
      'immutableSubscriptionId': ?immutableSubscriptionId,
      'location': ?location,
      'manualPrivateLinkServiceConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateLinkServiceConnection>,
            List<Map<String, dynamic>>
          >(
            manualPrivateLinkServiceConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateLinkServiceConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateLinkServiceConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateLinkServiceConnection>,
            List<Map<String, dynamic>>
          >(
            privateLinkServiceConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateLinkServiceConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateLinkServiceProxies':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateLinkServiceProxy>,
            List<Map<String, dynamic>>
          >(
            privateLinkServiceProxies,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateLinkServiceProxy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vnetTrafficTag': ?vnetTrafficTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      immutableResourceId: pulumi.decodeOptionalInput(
        map['immutableResourceId'],
        pulumi.decodeString,
      ),
      immutableSubscriptionId: pulumi.decodeOptionalInput(
        map['immutableSubscriptionId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      manualPrivateLinkServiceConnections: pulumi.decodeOptionalInput(
        map['manualPrivateLinkServiceConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkServiceConnection.fromMap,
        ),
      ),
      privateLinkServiceConnections: pulumi.decodeOptionalInput(
        map['privateLinkServiceConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkServiceConnection.fromMap,
        ),
      ),
      privateLinkServiceProxies: pulumi.decodeOptionalInput(
        map['privateLinkServiceProxies'],
        (value) =>
            pulumi.decodeObjectList(value, PrivateLinkServiceProxy.fromMap),
      ),
      vnetTrafficTag: pulumi.decodeOptionalInput(
        map['vnetTrafficTag'],
        pulumi.decodeString,
      ),
    );
  }
}
