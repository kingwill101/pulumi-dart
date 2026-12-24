// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_group_load_balancer_info_target_group_pair_info_prod_traffic_route.dart';
import 'deployment_group_load_balancer_info_target_group_pair_info_target_group.dart';
import 'deployment_group_load_balancer_info_target_group_pair_info_test_traffic_route.dart';

class const DeploymentGroupLoadBalancerInfoTargetGroupPairInfo({
  /// Configuration block for the production traffic route (documented below).
  required final pulumi.Input<
    DeploymentGroupLoadBalancerInfoTargetGroupPairInfoProdTrafficRoute
  >
  prodTrafficRoute,

  /// Configuration blocks for a target group within a target group pair (documented below).
  required final pulumi.Input<
    List<DeploymentGroupLoadBalancerInfoTargetGroupPairInfoTargetGroup>
  >
  targetGroups,

  /// Configuration block for the test traffic route (documented below).
  final pulumi.Input<
    DeploymentGroupLoadBalancerInfoTargetGroupPairInfoTestTrafficRoute?
  >?
  testTrafficRoute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prodTrafficRoute':
          pulumi.Input.mapInputValue<
            DeploymentGroupLoadBalancerInfoTargetGroupPairInfoProdTrafficRoute,
            Map<String, dynamic>
          >(prodTrafficRoute, (value) => value.toMap()),
      'targetGroups':
          pulumi.Input.mapInputValue<
            List<DeploymentGroupLoadBalancerInfoTargetGroupPairInfoTargetGroup>,
            List<Map<String, dynamic>>
          >(
            targetGroups,
            (value) =>
                pulumi.Input.encodeList<
                  DeploymentGroupLoadBalancerInfoTargetGroupPairInfoTargetGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'testTrafficRoute':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentGroupLoadBalancerInfoTargetGroupPairInfoTestTrafficRoute,
            Map<String, dynamic>
          >(testTrafficRoute, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prodTrafficRoute: pulumi.decodeObjectInput(
        map['prodTrafficRoute'],
        DeploymentGroupLoadBalancerInfoTargetGroupPairInfoProdTrafficRoute
            .fromMap,
      ),
      targetGroups: pulumi.decodeInput(
        map['targetGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          DeploymentGroupLoadBalancerInfoTargetGroupPairInfoTargetGroup.fromMap,
        ),
      ),
      testTrafficRoute: pulumi.decodeOptionalObjectInput(
        map['testTrafficRoute'],
        DeploymentGroupLoadBalancerInfoTargetGroupPairInfoTestTrafficRoute
            .fromMap,
      ),
    );
  }
}
