// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/pod_template_spec_patch.dart';
import '../meta/label_selector_patch.dart';
import 'daemon_set_update_strategy_patch.dart';

/// DaemonSetSpec is the specification of a daemon set.
class const DaemonSetSpecPatch({
  /// The minimum number of seconds for which a newly created DaemonSet pod should be ready without any of its container crashing, for it to be considered available. Defaults to 0 (pod will be considered available as soon as it is ready).
  final pulumi.Input<int?>? minReadySeconds,

  /// The number of old history to retain to allow rollback. This is a pointer to distinguish between explicit zero and not specified. Defaults to 10.
  final pulumi.Input<int?>? revisionHistoryLimit,

  /// A label query over pods that are managed by the daemon set. Must match in order to be controlled. If empty, defaulted to labels on Pod template. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/#label-selectors
  final pulumi.Input<LabelSelectorPatch?>? selector,

  /// An object that describes the pod that will be created. The DaemonSet will create exactly one copy of this pod on every node that matches the template's node selector (or on every node if no node selector is specified). More info: https://kubernetes.io/docs/concepts/workloads/controllers/replicationcontroller#pod-template
  final pulumi.Input<PodTemplateSpecPatch?>? template,

  /// DEPRECATED. A sequence number representing a specific generation of the template. Populated by the system. It can be set only during the creation.
  final pulumi.Input<int?>? templateGeneration,

  /// An update strategy to replace existing DaemonSet pods with new pods.
  final pulumi.Input<DaemonSetUpdateStrategyPatch?>? updateStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minReadySeconds': ?minReadySeconds,
      'revisionHistoryLimit': ?revisionHistoryLimit,
      'selector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelectorPatch,
            Map<String, dynamic>
          >(selector, (value) => value.toMap()),
      'template':
          ?pulumi.Input.mapOptionalInputValue<
            PodTemplateSpecPatch,
            Map<String, dynamic>
          >(template, (value) => value.toMap()),
      'templateGeneration': ?templateGeneration,
      'updateStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            DaemonSetUpdateStrategyPatch,
            Map<String, dynamic>
          >(updateStrategy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minReadySeconds: pulumi.decodeOptionalInput(
        map['minReadySeconds'],
        pulumi.decodeInt,
      ),
      revisionHistoryLimit: pulumi.decodeOptionalInput(
        map['revisionHistoryLimit'],
        pulumi.decodeInt,
      ),
      selector: pulumi.decodeOptionalObjectInput(
        map['selector'],
        LabelSelectorPatch.fromMap,
      ),
      template: pulumi.decodeOptionalObjectInput(
        map['template'],
        PodTemplateSpecPatch.fromMap,
      ),
      templateGeneration: pulumi.decodeOptionalInput(
        map['templateGeneration'],
        pulumi.decodeInt,
      ),
      updateStrategy: pulumi.decodeOptionalObjectInput(
        map['updateStrategy'],
        DaemonSetUpdateStrategyPatch.fromMap,
      ),
    );
  }
}
