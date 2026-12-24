// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetworkPeering.
class const GetNetworkPeeringResult({
  final String? deletionPolicy,
  final bool? exportCustomRoutes,
  final bool? exportSubnetRoutesWithPublicIp,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? importCustomRoutes,
  final bool? importSubnetRoutesWithPublicIp,
  final String? name,
  final String? network,
  final String? peerNetwork,
  final String? stackType,
  final String? state,
  final String? stateDetails,
  final String? updateStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'exportCustomRoutes': ?exportCustomRoutes,
      'exportSubnetRoutesWithPublicIp': ?exportSubnetRoutesWithPublicIp,
      'id': ?id,
      'importCustomRoutes': ?importCustomRoutes,
      'importSubnetRoutesWithPublicIp': ?importSubnetRoutesWithPublicIp,
      'name': ?name,
      'network': ?network,
      'peerNetwork': ?peerNetwork,
      'stackType': ?stackType,
      'state': ?state,
      'stateDetails': ?stateDetails,
      'updateStrategy': ?updateStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      exportCustomRoutes: pulumi.decodeOptional(
        map['exportCustomRoutes'],
        pulumi.decodeBool,
      ),
      exportSubnetRoutesWithPublicIp: pulumi.decodeOptional(
        map['exportSubnetRoutesWithPublicIp'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      importCustomRoutes: pulumi.decodeOptional(
        map['importCustomRoutes'],
        pulumi.decodeBool,
      ),
      importSubnetRoutesWithPublicIp: pulumi.decodeOptional(
        map['importSubnetRoutesWithPublicIp'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      peerNetwork: pulumi.decodeOptional(
        map['peerNetwork'],
        pulumi.decodeString,
      ),
      stackType: pulumi.decodeOptional(map['stackType'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateDetails: pulumi.decodeOptional(
        map['stateDetails'],
        pulumi.decodeString,
      ),
      updateStrategy: pulumi.decodeOptional(
        map['updateStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
