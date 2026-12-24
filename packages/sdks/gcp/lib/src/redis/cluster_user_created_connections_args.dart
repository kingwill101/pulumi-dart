// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_user_created_connections_cluster_endpoint.dart';

/// {@template pulumi_redis_cluster_user_created_connections_cluster_user_created_connections_args_doc}
/// The set of arguments for ClusterUserCreatedConnections.
/// {@endtemplate}
/// {@macro pulumi_redis_cluster_user_created_connections_cluster_user_created_connections_args_doc}
class const ClusterUserCreatedConnectionsArgs({
  /// A list of cluster endpoints
  /// Structure is documented below.
  final pulumi.Input<List<ClusterUserCreatedConnectionsClusterEndpoint>?>?
  clusterEndpoints,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The name of the Redis cluster these endpoints should be added to.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The name of the region of the Redis cluster these endpoints should be added to.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterUserCreatedConnectionsClusterEndpoint>,
            List<Map<String, dynamic>>
          >(
            clusterEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterUserCreatedConnectionsClusterEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionPolicy': ?deletionPolicy,
      'name': ?name,
      'project': ?project,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterEndpoints: pulumi.decodeOptionalInput(
        map['clusterEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterUserCreatedConnectionsClusterEndpoint.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
