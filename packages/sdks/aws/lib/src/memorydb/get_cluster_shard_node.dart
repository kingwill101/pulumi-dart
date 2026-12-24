// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_shard_node_endpoint.dart';

class const GetClusterShardNode({
  /// Availability Zone in which the node resides.
  required final pulumi.Input<String> availabilityZone,

  /// Date and time when the node was created. Example: `2022-01-01T21:00:00Z`.
  required final pulumi.Input<String> createTime,
  required final pulumi.Input<List<GetClusterShardNodeEndpoint>> endpoints,

  /// Name of the cluster.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': availabilityZone,
      'createTime': createTime,
      'endpoints':
          pulumi.Input.mapInputValue<
            List<GetClusterShardNodeEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterShardNodeEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      endpoints: pulumi.decodeInput(
        map['endpoints'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterShardNodeEndpoint.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
