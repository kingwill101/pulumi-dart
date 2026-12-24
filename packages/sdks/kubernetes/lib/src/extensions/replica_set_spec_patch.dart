// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/pod_template_spec_patch.dart';
import '../meta/label_selector_patch.dart';

/// ReplicaSetSpec is the specification of a ReplicaSet.
class const ReplicaSetSpecPatch({
  /// Minimum number of seconds for which a newly created pod should be ready without any of its container crashing, for it to be considered available. Defaults to 0 (pod will be considered available as soon as it is ready)
  final pulumi.Input<int?>? minReadySeconds,

  /// Replicas is the number of desired replicas. This is a pointer to distinguish between explicit zero and unspecified. Defaults to 1. More info: https://kubernetes.io/docs/concepts/workloads/controllers/replicationcontroller/#what-is-a-replicationcontroller
  final pulumi.Input<int?>? replicas,

  /// Selector is a label query over pods that should match the replica count. If the selector is empty, it is defaulted to the labels present on the pod template. Label keys and values that must match in order to be controlled by this replica set. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/#label-selectors
  final pulumi.Input<LabelSelectorPatch?>? selector,

  /// Template is the object that describes the pod that will be created if insufficient replicas are detected. More info: https://kubernetes.io/docs/concepts/workloads/controllers/replicationcontroller#pod-template
  final pulumi.Input<PodTemplateSpecPatch?>? template,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minReadySeconds': ?minReadySeconds,
      'replicas': ?replicas,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minReadySeconds: pulumi.decodeOptionalInput(
        map['minReadySeconds'],
        pulumi.decodeInt,
      ),
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
      selector: pulumi.decodeOptionalObjectInput(
        map['selector'],
        LabelSelectorPatch.fromMap,
      ),
      template: pulumi.decodeOptionalObjectInput(
        map['template'],
        PodTemplateSpecPatch.fromMap,
      ),
    );
  }
}
