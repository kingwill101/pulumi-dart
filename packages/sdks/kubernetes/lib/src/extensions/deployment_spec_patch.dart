// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/pod_template_spec_patch.dart';
import '../meta/label_selector_patch.dart';
import 'deployment_strategy_patch.dart';
import 'rollback_config_patch.dart';

/// DeploymentSpec is the specification of the desired behavior of the Deployment.
class const DeploymentSpecPatch({
  /// Minimum number of seconds for which a newly created pod should be ready without any of its container crashing, for it to be considered available. Defaults to 0 (pod will be considered available as soon as it is ready)
  final pulumi.Input<int?>? minReadySeconds,

  /// Indicates that the deployment is paused and will not be processed by the deployment controller.
  final pulumi.Input<bool?>? paused,

  /// The maximum time in seconds for a deployment to make progress before it is considered to be failed. The deployment controller will continue to process failed deployments and a condition with a ProgressDeadlineExceeded reason will be surfaced in the deployment status. Note that progress will not be estimated during the time a deployment is paused. This is set to the max value of int32 (i.e. 2147483647) by default, which means "no deadline".
  final pulumi.Input<int?>? progressDeadlineSeconds,

  /// Number of desired pods. This is a pointer to distinguish between explicit zero and not specified. Defaults to 1.
  final pulumi.Input<int?>? replicas,

  /// The number of old ReplicaSets to retain to allow rollback. This is a pointer to distinguish between explicit zero and not specified. This is set to the max value of int32 (i.e. 2147483647) by default, which means "retaining all old RelicaSets".
  final pulumi.Input<int?>? revisionHistoryLimit,

  /// DEPRECATED. The config this deployment is rolling back to. Will be cleared after rollback is done.
  final pulumi.Input<RollbackConfigPatch?>? rollbackTo,

  /// Label selector for pods. Existing ReplicaSets whose pods are selected by this will be the ones affected by this deployment.
  final pulumi.Input<LabelSelectorPatch?>? selector,

  /// The deployment strategy to use to replace existing pods with new ones.
  final pulumi.Input<DeploymentStrategyPatch?>? strategy,

  /// Template describes the pods that will be created.
  final pulumi.Input<PodTemplateSpecPatch?>? template,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minReadySeconds': ?minReadySeconds,
      'paused': ?paused,
      'progressDeadlineSeconds': ?progressDeadlineSeconds,
      'replicas': ?replicas,
      'revisionHistoryLimit': ?revisionHistoryLimit,
      'rollbackTo':
          ?pulumi.Input.mapOptionalInputValue<
            RollbackConfigPatch,
            Map<String, dynamic>
          >(rollbackTo, (value) => value.toMap()),
      'selector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelectorPatch,
            Map<String, dynamic>
          >(selector, (value) => value.toMap()),
      'strategy':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentStrategyPatch,
            Map<String, dynamic>
          >(strategy, (value) => value.toMap()),
      'template':
          ?pulumi.Input.mapOptionalInputValue<
            PodTemplateSpecPatch,
            Map<String, dynamic>
          >(template, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minReadySeconds: pulumi.decodeOptionalInput(
        map['minReadySeconds'],
        pulumi.decodeInt,
      ),
      paused: pulumi.decodeOptionalInput(map['paused'], pulumi.decodeBool),
      progressDeadlineSeconds: pulumi.decodeOptionalInput(
        map['progressDeadlineSeconds'],
        pulumi.decodeInt,
      ),
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
      revisionHistoryLimit: pulumi.decodeOptionalInput(
        map['revisionHistoryLimit'],
        pulumi.decodeInt,
      ),
      rollbackTo: pulumi.decodeOptionalObjectInput(
        map['rollbackTo'],
        RollbackConfigPatch.fromMap,
      ),
      selector: pulumi.decodeOptionalObjectInput(
        map['selector'],
        LabelSelectorPatch.fromMap,
      ),
      strategy: pulumi.decodeOptionalObjectInput(
        map['strategy'],
        DeploymentStrategyPatch.fromMap,
      ),
      template: pulumi.decodeOptionalObjectInput(
        map['template'],
        PodTemplateSpecPatch.fromMap,
      ),
    );
  }
}
