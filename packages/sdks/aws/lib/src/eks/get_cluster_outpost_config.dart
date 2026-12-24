// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_outpost_config_control_plane_placement.dart';
import 'get_cluster_outpost_config_etcd_placement.dart';

class const GetClusterOutpostConfig({
  /// The Amazon EC2 instance type for all Kubernetes control plane instances.
  required final pulumi.Input<String> controlPlaneInstanceType,

  /// An object representing the placement configuration for all the control plane instances of your local Amazon EKS cluster on AWS Outpost.
  required final pulumi.Input<
    List<GetClusterOutpostConfigControlPlanePlacement>
  >
  controlPlanePlacements,

  /// Amazon EC2 instance type for etcd instances.
  required final pulumi.Input<String> etcdInstanceType,

  /// Placement configuration for the etcd instances.
  required final pulumi.Input<List<GetClusterOutpostConfigEtcdPlacement>>
  etcdPlacements,

  /// List of ARNs of the Outposts hosting the EKS cluster. Only a single ARN is supported currently.
  required final pulumi.Input<List<String>> outpostArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlPlaneInstanceType': controlPlaneInstanceType,
      'controlPlanePlacements':
          pulumi.Input.mapInputValue<
            List<GetClusterOutpostConfigControlPlanePlacement>,
            List<Map<String, dynamic>>
          >(
            controlPlanePlacements,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterOutpostConfigControlPlanePlacement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etcdInstanceType': etcdInstanceType,
      'etcdPlacements':
          pulumi.Input.mapInputValue<
            List<GetClusterOutpostConfigEtcdPlacement>,
            List<Map<String, dynamic>>
          >(
            etcdPlacements,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterOutpostConfigEtcdPlacement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outpostArns': outpostArns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlaneInstanceType: pulumi.decodeInput(
        map['controlPlaneInstanceType'],
        pulumi.decodeString,
      ),
      controlPlanePlacements: pulumi.decodeInput(
        map['controlPlanePlacements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterOutpostConfigControlPlanePlacement.fromMap,
        ),
      ),
      etcdInstanceType: pulumi.decodeInput(
        map['etcdInstanceType'],
        pulumi.decodeString,
      ),
      etcdPlacements: pulumi.decodeInput(
        map['etcdPlacements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterOutpostConfigEtcdPlacement.fromMap,
        ),
      ),
      outpostArns: pulumi.decodeInput(
        map['outpostArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
