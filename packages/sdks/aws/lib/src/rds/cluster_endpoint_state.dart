// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ClusterEndpoint resources.
class const ClusterEndpointState({
  /// ARN of cluster
  final pulumi.Input<String?>? arn,

  /// Identifier to use for the new endpoint. This parameter is stored as a lowercase string.
  final pulumi.Input<String?>? clusterEndpointIdentifier,

  /// Cluster identifier.
  final pulumi.Input<String?>? clusterIdentifier,

  /// Type of the endpoint. One of: READER , ANY .
  final pulumi.Input<String?>? customEndpointType,

  /// Custom endpoint for the Aurora cluster
  final pulumi.Input<String?>? endpoint,

  /// List of DB instance identifiers that aren't part of the custom endpoint group. All other eligible instances are reachable through the custom endpoint. Only relevant if the list of static members is empty. Conflicts with `staticMembers`.
  final pulumi.Input<List<String>?>? excludedMembers,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of DB instance identifiers that are part of the custom endpoint group. Conflicts with `excludedMembers`.
  final pulumi.Input<List<String>?>? staticMembers,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'clusterEndpointIdentifier': ?clusterEndpointIdentifier,
      'clusterIdentifier': ?clusterIdentifier,
      'customEndpointType': ?customEndpointType,
      'endpoint': ?endpoint,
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
      customEndpointType: pulumi.decodeOptionalInput(
        map['customEndpointType'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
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
