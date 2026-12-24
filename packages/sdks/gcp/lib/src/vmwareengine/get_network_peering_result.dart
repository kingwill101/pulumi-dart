// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetworkPeering.
class const GetNetworkPeeringResult({
  final String? createTime,
  final String? deletionPolicy,
  final String? description,
  final bool? exportCustomRoutes,
  final bool? exportCustomRoutesWithPublicIp,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? importCustomRoutes,
  final bool? importCustomRoutesWithPublicIp,
  final String? name,
  final String? peerNetwork,
  final String? peerNetworkType,
  final String? project,
  final String? state,
  final String? stateDetails,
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
      'exportCustomRoutes': ?exportCustomRoutes,
      'exportCustomRoutesWithPublicIp': ?exportCustomRoutesWithPublicIp,
      'id': ?id,
      'importCustomRoutes': ?importCustomRoutes,
      'importCustomRoutesWithPublicIp': ?importCustomRoutesWithPublicIp,
      'name': ?name,
      'peerNetwork': ?peerNetwork,
      'peerNetworkType': ?peerNetworkType,
      'project': ?project,
      'state': ?state,
      'stateDetails': ?stateDetails,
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
      exportCustomRoutes: pulumi.decodeOptional(
        map['exportCustomRoutes'],
        pulumi.decodeBool,
      ),
      exportCustomRoutesWithPublicIp: pulumi.decodeOptional(
        map['exportCustomRoutesWithPublicIp'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      importCustomRoutes: pulumi.decodeOptional(
        map['importCustomRoutes'],
        pulumi.decodeBool,
      ),
      importCustomRoutesWithPublicIp: pulumi.decodeOptional(
        map['importCustomRoutesWithPublicIp'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peerNetwork: pulumi.decodeOptional(
        map['peerNetwork'],
        pulumi.decodeString,
      ),
      peerNetworkType: pulumi.decodeOptional(
        map['peerNetworkType'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateDetails: pulumi.decodeOptional(
        map['stateDetails'],
        pulumi.decodeString,
      ),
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
