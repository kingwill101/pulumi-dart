// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_kube_scheduler_config_node_resources_fit.dart';

class const GetClusterKubeSchedulerConfig({
  /// Configuration for the NodeResourcesFit scheduler plugin.
  required final pulumi.Input<
    List<GetClusterKubeSchedulerConfigNodeResourcesFit>
  >
  nodeResourcesFits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeResourcesFits':
          pulumi.Input.mapInputValue<
            List<GetClusterKubeSchedulerConfigNodeResourcesFit>,
            List<Map<String, dynamic>>
          >(
            nodeResourcesFits,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterKubeSchedulerConfigNodeResourcesFit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeResourcesFits: pulumi.decodeInput(
        map['nodeResourcesFits'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterKubeSchedulerConfigNodeResourcesFit.fromMap,
        ),
      ),
    );
  }
}
