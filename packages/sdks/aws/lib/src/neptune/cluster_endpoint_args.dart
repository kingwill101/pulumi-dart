// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_neptune_cluster_endpoint_cluster_endpoint_args_doc}
/// The set of arguments for ClusterEndpoint.
/// {@endtemplate}
/// {@macro pulumi_neptune_cluster_endpoint_cluster_endpoint_args_doc}
class const ClusterEndpointArgs({
  /// Identifier of the endpoint.
  required final pulumi.Input<String> clusterEndpointIdentifier,

  /// DB cluster identifier of the DB cluster associated with the endpoint.
  required final pulumi.Input<String> clusterIdentifier,

  /// Type of the endpoint. One of: `READER`, `WRITER`, `ANY`.
  required final pulumi.Input<String> endpointType,

  /// List of DB instance identifiers that aren't part of the custom endpoint group. All other eligible instances are reachable through the custom endpoint. Only relevant if the list of static members is empty.
  final pulumi.Input<List<String>?>? excludedMembers,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of DB instance identifiers that are part of the custom endpoint group.
  final pulumi.Input<List<String>?>? staticMembers,

  /// Map of tags to assign to the Neptune cluster. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterEndpointIdentifier': clusterEndpointIdentifier,
      'clusterIdentifier': clusterIdentifier,
      'endpointType': endpointType,
      'excludedMembers': ?excludedMembers,
      'region': ?region,
      'staticMembers': ?staticMembers,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterEndpointIdentifier: pulumi.decodeInput(
        map['clusterEndpointIdentifier'],
        pulumi.decodeString,
      ),
      clusterIdentifier: pulumi.decodeInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      excludedMembers: pulumi.decodeOptionalInput(
        map['excludedMembers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      staticMembers: pulumi.decodeOptionalInput(
        map['staticMembers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
