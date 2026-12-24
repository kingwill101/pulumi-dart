// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ClusterEndpoint resources.
class const ClusterEndpointState({
  /// Neptune Cluster Endpoint ARN.
  final pulumi.Input<String?>? arn,

  /// Identifier of the endpoint.
  final pulumi.Input<String?>? clusterEndpointIdentifier,

  /// DB cluster identifier of the DB cluster associated with the endpoint.
  final pulumi.Input<String?>? clusterIdentifier,

  /// DNS address of the endpoint.
  final pulumi.Input<String?>? endpoint,

  /// Type of the endpoint. One of: `READER`, `WRITER`, `ANY`.
  final pulumi.Input<String?>? endpointType,

  /// List of DB instance identifiers that aren't part of the custom endpoint group. All other eligible instances are reachable through the custom endpoint. Only relevant if the list of static members is empty.
  final pulumi.Input<List<String>?>? excludedMembers,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of DB instance identifiers that are part of the custom endpoint group.
  final pulumi.Input<List<String>?>? staticMembers,

  /// Map of tags to assign to the Neptune cluster. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'clusterEndpointIdentifier': ?clusterEndpointIdentifier,
      'clusterIdentifier': ?clusterIdentifier,
      'endpoint': ?endpoint,
      'endpointType': ?endpointType,
      'excludedMembers': ?excludedMembers,
      'region': ?region,
      'staticMembers': ?staticMembers,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      clusterEndpointIdentifier: pulumi.decodeOptionalInput(
        map['clusterEndpointIdentifier'],
        pulumi.decodeString,
      ),
      clusterIdentifier: pulumi.decodeOptionalInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeOptionalInput(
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
