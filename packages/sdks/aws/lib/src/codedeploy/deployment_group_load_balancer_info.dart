// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_group_load_balancer_info_elb_info.dart';
import 'deployment_group_load_balancer_info_target_group_info.dart';
import 'deployment_group_load_balancer_info_target_group_pair_info.dart';

class const DeploymentGroupLoadBalancerInfo({
  /// The Classic Elastic Load Balancer to use in a deployment. Conflicts with `targetGroupInfo` and `targetGroupPairInfo`.
  final pulumi.Input<List<DeploymentGroupLoadBalancerInfoElbInfo>?>? elbInfos,

  /// The (Application/Network Load Balancer) target group to use in a deployment. Conflicts with `elbInfo` and `targetGroupPairInfo`.
  final pulumi.Input<List<DeploymentGroupLoadBalancerInfoTargetGroupInfo>?>?
  targetGroupInfos,

  /// The (Application/Network Load Balancer) target group pair to use in a deployment. Conflicts with `elbInfo` and `targetGroupInfo`.
  final pulumi.Input<DeploymentGroupLoadBalancerInfoTargetGroupPairInfo?>?
  targetGroupPairInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elbInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentGroupLoadBalancerInfoElbInfo>,
            List<Map<String, dynamic>>
          >(
            elbInfos,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentGroupLoadBalancerInfoElbInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetGroupInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeploymentGroupLoadBalancerInfoTargetGroupInfo>,
            List<Map<String, dynamic>>
          >(
            targetGroupInfos,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentGroupLoadBalancerInfoTargetGroupInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetGroupPairInfo':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentGroupLoadBalancerInfoTargetGroupPairInfo,
            Map<String, dynamic>
          >(targetGroupPairInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elbInfos: pulumi.decodeOptionalInput(
        map['elbInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentGroupLoadBalancerInfoElbInfo.fromMap,
        ),
      ),
      targetGroupInfos: pulumi.decodeOptionalInput(
        map['targetGroupInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentGroupLoadBalancerInfoTargetGroupInfo.fromMap,
        ),
      ),
      targetGroupPairInfo: pulumi.decodeOptionalObjectInput(
        map['targetGroupPairInfo'],
        DeploymentGroupLoadBalancerInfoTargetGroupPairInfo.fromMap,
      ),
    );
  }
}
