// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listCapacityPoolCachePeeringPassphrases.
class const ListCapacityPoolCachePeeringPassphrasesResult({
  /// The cluster peering command.
  final String? clusterPeeringCommand,

  /// The cluster peering passphrase.
  final String? clusterPeeringPassphrase,

  /// The vserver peering command.
  final String? vserverPeeringCommand,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterPeeringCommand': ?clusterPeeringCommand,
      'clusterPeeringPassphrase': ?clusterPeeringPassphrase,
      'vserverPeeringCommand': ?vserverPeeringCommand,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterPeeringCommand: pulumi.decodeOptional(
        map['clusterPeeringCommand'],
        pulumi.decodeString,
      ),
      clusterPeeringPassphrase: pulumi.decodeOptional(
        map['clusterPeeringPassphrase'],
        pulumi.decodeString,
      ),
      vserverPeeringCommand: pulumi.decodeOptional(
        map['vserverPeeringCommand'],
        pulumi.decodeString,
      ),
    );
  }
}
