// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_shard_node_endpoint.dart';

class const ClusterShardNode({
  /// Availability Zone in which the node resides.
  final pulumi.Input<String?>? availabilityZone,

  /// Date and time when the node was created. Example: `2022-01-01T21:00:00Z`.
  final pulumi.Input<String?>? createTime,
  final pulumi.Input<List<ClusterShardNodeEndpoint>?>? endpoints,

  /// Name of the cluster. If omitted, the provider will assign a random, unique name. Conflicts with `namePrefix`.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'createTime': ?createTime,
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterShardNodeEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterShardNodeEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterShardNodeEndpoint.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
