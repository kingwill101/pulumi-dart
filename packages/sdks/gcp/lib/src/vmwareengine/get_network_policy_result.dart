// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_policy_external_ip.dart';
import 'get_network_policy_internet_access.dart';

/// Result data returned by getNetworkPolicy.
class const GetNetworkPolicyResult({
  final String? createTime,
  final String? deletionPolicy,
  final String? description,
  final String? edgeServicesCidr,
  final List<GetNetworkPolicyExternalIp>? externalIps,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetNetworkPolicyInternetAccess>? internetAccesses,
  final String? location,
  final String? name,
  final String? project,
  final String? uid,
  final String? updateTime,
  final String? vmwareEngineNetwork,
  final String? vmwareEngineNetworkCanonical,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'edgeServicesCidr': ?edgeServicesCidr,
      'externalIps': ?switch (externalIps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkPolicyExternalIp,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'internetAccesses': ?switch (internetAccesses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkPolicyInternetAccess,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'vmwareEngineNetwork': ?vmwareEngineNetwork,
      'vmwareEngineNetworkCanonical': ?vmwareEngineNetworkCanonical,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      edgeServicesCidr: pulumi.decodeOptional(
        map['edgeServicesCidr'],
        pulumi.decodeString,
      ),
      externalIps: pulumi.decodeOptional(
        map['externalIps'],
        (value) =>
            pulumi.decodeObjectList(value, GetNetworkPolicyExternalIp.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      internetAccesses: pulumi.decodeOptional(
        map['internetAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkPolicyInternetAccess.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      vmwareEngineNetwork: pulumi.decodeOptional(
        map['vmwareEngineNetwork'],
        pulumi.decodeString,
      ),
      vmwareEngineNetworkCanonical: pulumi.decodeOptional(
        map['vmwareEngineNetworkCanonical'],
        pulumi.decodeString,
      ),
    );
  }
}
