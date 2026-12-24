// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_vpc_network.dart';

/// Result data returned by getNetwork.
class const GetNetworkResult({
  final String? createTime,
  final String? deletionPolicy,
  final String? description,
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? name,
  final String? project,
  final String? state,
  final String? type,
  final String? uid,
  final String? updateTime,
  final List<GetNetworkVpcNetwork>? vpcNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'state': ?state,
      'type': ?type,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'vpcNetworks': ?switch (vpcNetworks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetNetworkVpcNetwork, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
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
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      vpcNetworks: pulumi.decodeOptional(
        map['vpcNetworks'],
        (value) => pulumi.decodeObjectList(value, GetNetworkVpcNetwork.fromMap),
      ),
    );
  }
}
