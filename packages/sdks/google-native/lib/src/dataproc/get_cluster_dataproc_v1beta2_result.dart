// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_config_response_dataproc_v1beta2.dart';
import 'cluster_metrics_response_dataproc_v1beta2.dart';
import 'cluster_status_response_dataproc_v1beta2.dart';

/// Result data returned by getCluster.
class const GetClusterDataprocV1beta2Result({
  /// The cluster name. Cluster names within a project must be unique. Names of deleted clusters can be reused.
  final String? clusterName,

  /// A cluster UUID (Unique Universal Identifier). Dataproc generates this value when it creates the cluster.
  final String? clusterUuid,

  /// The cluster config. Note that Dataproc may set default values, and values may change when clusters are updated.
  final ClusterConfigResponseDataprocV1beta2? config,

  /// Optional. The labels to associate with this cluster. Label keys must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). Label values may be empty, but, if present, must contain 1 to 63 characters, and must conform to RFC 1035 (https://www.ietf.org/rfc/rfc1035.txt). No more than 32 labels can be associated with a cluster.
  final Map<String, String>? labels,

  /// Contains cluster daemon metrics such as HDFS and YARN stats.Beta Feature: This report is available for testing purposes only. It may be changed before final release.
  final ClusterMetricsResponseDataprocV1beta2? metrics,

  /// The Google Cloud Platform project ID that the cluster belongs to.
  final String? project,

  /// Cluster status.
  final ClusterStatusResponseDataprocV1beta2? status,

  /// The previous cluster status.
  final List<ClusterStatusResponseDataprocV1beta2>? statusHistory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': ?clusterName,
      'clusterUuid': ?clusterUuid,
      'config': ?config?.toMap(),
      'labels': ?labels,
      'metrics': ?metrics?.toMap(),
      'project': ?project,
      'status': ?status?.toMap(),
      'statusHistory': ?switch (statusHistory) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ClusterStatusResponseDataprocV1beta2,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeOptional(
        map['clusterName'],
        pulumi.decodeString,
      ),
      clusterUuid: pulumi.decodeOptional(
        map['clusterUuid'],
        pulumi.decodeString,
      ),
      config: pulumi.decodeNullableObject(
        map['config'],
        ClusterConfigResponseDataprocV1beta2.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metrics: pulumi.decodeNullableObject(
        map['metrics'],
        ClusterMetricsResponseDataprocV1beta2.fromMap,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      status: pulumi.decodeNullableObject(
        map['status'],
        ClusterStatusResponseDataprocV1beta2.fromMap,
      ),
      statusHistory: pulumi.decodeOptional(
        map['statusHistory'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterStatusResponseDataprocV1beta2.fromMap,
        ),
      ),
    );
  }
}
