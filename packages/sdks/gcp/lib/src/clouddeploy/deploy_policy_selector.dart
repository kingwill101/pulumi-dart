// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deploy_policy_selector_delivery_pipeline.dart';
import 'deploy_policy_selector_target.dart';

class const DeployPolicySelector({
  /// Contains attributes about a delivery pipeline.
  /// Structure is documented below.
  final pulumi.Input<DeployPolicySelectorDeliveryPipeline?>? deliveryPipeline,

  /// Contains attributes about a target.
  /// Structure is documented below.
  final pulumi.Input<DeployPolicySelectorTarget?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryPipeline':
          ?pulumi.Input.mapOptionalInputValue<
            DeployPolicySelectorDeliveryPipeline,
            Map<String, dynamic>
          >(deliveryPipeline, (value) => value.toMap()),
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            DeployPolicySelectorTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryPipeline: pulumi.decodeOptionalObjectInput(
        map['deliveryPipeline'],
        DeployPolicySelectorDeliveryPipeline.fromMap,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        DeployPolicySelectorTarget.fromMap,
      ),
    );
  }
}
