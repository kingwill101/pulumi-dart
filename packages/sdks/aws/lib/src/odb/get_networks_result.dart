// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_networks_odb_network.dart';

/// Result data returned by getNetworks.
class const GetNetworksResult({
  /// List of odb networks returns basic information about odb networks.
  final List<GetNetworksOdbNetwork>? odbNetworks,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'odbNetworks': ?switch (odbNetworks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetNetworksOdbNetwork, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      odbNetworks: pulumi.decodeOptional(
        map['odbNetworks'],
        (value) =>
            pulumi.decodeObjectList(value, GetNetworksOdbNetwork.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
