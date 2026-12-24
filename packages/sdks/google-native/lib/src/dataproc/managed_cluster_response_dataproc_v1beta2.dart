// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_config_response_dataproc_v1beta2.dart';

/// Cluster that is managed by the workflow.
class const ManagedClusterResponseDataprocV1beta2({
  /// The cluster name prefix. A unique cluster name will be formed by appending a random suffix.The name must contain only lower-case letters (a-z), numbers (0-9), and hyphens (-). Must begin with a letter. Cannot begin or end with hyphen. Must consist of between 2 and 35 characters.
  required final pulumi.Input<String> clusterName,

  /// The cluster configuration.
  required final pulumi.Input<ClusterConfigResponseDataprocV1beta2> config,

  /// Optional. The labels to associate with this cluster.Label keys must be between 1 and 63 characters long, and must conform to the following PCRE regular expression: \p{Ll}\p{Lo}{0,62}Label values must be between 1 and 63 characters long, and must conform to the following PCRE regular expression: \p{Ll}\p{Lo}\p{N}_-{0,63}No more than 32 labels can be associated with a given cluster.
  required final pulumi.Input<Map<String, String>> labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'config':
          pulumi.Input.mapInputValue<
            ClusterConfigResponseDataprocV1beta2,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'labels': labels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      config: pulumi.decodeObjectInput(
        map['config'],
        ClusterConfigResponseDataprocV1beta2.fromMap,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
