// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_kube_scheduler_config_node_resources_fit.dart';

class const ClusterKubeSchedulerConfig({
  /// Configuration block for the NodeResourcesFit scheduler plugin. Detailed below.
  final pulumi.Input<ClusterKubeSchedulerConfigNodeResourcesFit?>?
  nodeResourcesFit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeResourcesFit':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterKubeSchedulerConfigNodeResourcesFit,
            Map<String, dynamic>
          >(nodeResourcesFit, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeResourcesFit: pulumi.decodeOptionalObjectInput(
        map['nodeResourcesFit'],
        ClusterKubeSchedulerConfigNodeResourcesFit.fromMap,
      ),
    );
  }
}
