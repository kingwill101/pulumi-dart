// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'graph_timeouts.dart';
import 'graph_vector_search_configuration.dart';

/// Input properties used for looking up and filtering Graph resources.
class const GraphState({
  /// Graph resource ARN.
  final pulumi.Input<String?>? arn,

  /// Value that indicates whether the Graph has deletion protection enabled. The graph can't be deleted when deletion protection is enabled. Default: `true`.
  final pulumi.Input<bool?>? deletionProtection,

  /// Connection endpoint for the graph. For example: `g-12a3bcdef4.us-east-1.neptune-graph.amazonaws.com`
  final pulumi.Input<String?>? endpoint,

  /// User-supplied name for the Graph. If omitted, Terraform will assign a random, unique identifier. Conflicts with `graphNamePrefix`.
  final pulumi.Input<String?>? graphName,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `graphName`.
  final pulumi.Input<String?>? graphNamePrefix,

  /// ARN for the KMS encryption key. By Default, Neptune Analytics will use an AWS provided key ("AWS_OWNED_KEY"). This parameter is used if you want to encrypt the graph using a KMS Customer Managed Key (CMK).
  final pulumi.Input<String?>? kmsKeyIdentifier,

  /// Provisioned memory-optimized Neptune Capacity Units (m-NCUs) to use for the graph.
  ///
  /// The following arguments are optional:
  final pulumi.Input<int?>? provisionedMemory,

  /// Whether the Graph can be reached over the internet. Access to all graphs requires IAM authentication. When the Graph is publicly reachable, its DNS endpoint resolves to the public IP address from the internet. When the Graph isn't publicly reachable, you need to create a PrivateGraphEndpoint in a given VPC to ensure the DNS name resolves to a private IP address that is reachable from the VPC. Default: `false`.
  final pulumi.Input<bool?>? publicConnectivity,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Number of replicas you want when finished. All replicas will be provisioned in different availability zones. Replica Count should always be less than or equal to 2. Default: `1`.
  final pulumi.Input<int?>? replicaCount,

  /// Key-value tags for the graph. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<GraphTimeouts?>? timeouts,

  /// Vector search configuration for the graph. See `vectorSearchConfiguration` Block for details.
  final pulumi.Input<GraphVectorSearchConfiguration?>?
  vectorSearchConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'deletionProtection': ?deletionProtection,
      'endpoint': ?endpoint,
      'graphName': ?graphName,
      'graphNamePrefix': ?graphNamePrefix,
      'kmsKeyIdentifier': ?kmsKeyIdentifier,
      'provisionedMemory': ?provisionedMemory,
      'publicConnectivity': ?publicConnectivity,
      'region': ?region,
      'replicaCount': ?replicaCount,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            GraphTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vectorSearchConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GraphVectorSearchConfiguration,
            Map<String, dynamic>
          >(vectorSearchConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      graphName: pulumi.decodeOptionalInput(
        map['graphName'],
        pulumi.decodeString,
      ),
      graphNamePrefix: pulumi.decodeOptionalInput(
        map['graphNamePrefix'],
        pulumi.decodeString,
      ),
      kmsKeyIdentifier: pulumi.decodeOptionalInput(
        map['kmsKeyIdentifier'],
        pulumi.decodeString,
      ),
      provisionedMemory: pulumi.decodeOptionalInput(
        map['provisionedMemory'],
        pulumi.decodeInt,
      ),
      publicConnectivity: pulumi.decodeOptionalInput(
        map['publicConnectivity'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicaCount: pulumi.decodeOptionalInput(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        GraphTimeouts.fromMap,
      ),
      vectorSearchConfiguration: pulumi.decodeOptionalObjectInput(
        map['vectorSearchConfiguration'],
        GraphVectorSearchConfiguration.fromMap,
      ),
    );
  }
}
