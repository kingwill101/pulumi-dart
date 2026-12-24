import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/label_selector_patch.dart';

/// PodDisruptionBudgetSpec is a description of a PodDisruptionBudget.
class const PodDisruptionBudgetSpecPatch({
  /// maxUnavailable indicates that an eviction is allowed if at most "maxUnavailable" pods selected by "selector" are unavailable after the eviction, i.e. even in absence of the evicted pod. For example, one can prevent all voluntary evictions by specifying 0. This is a mutually exclusive setting with "minAvailable".
  final pulumi.Input<dynamic>? maxUnavailable,

  /// minAvailable indicates that an eviction is allowed if at least "minAvailable" pods selected by "selector" will still be available after the eviction, i.e. even in the absence of the evicted pod.  So for example you can prevent all voluntary evictions by specifying "100%".
  final pulumi.Input<dynamic>? minAvailable,

  /// selector is a label query over pods whose evictions are managed by the disruption budget. A null selector will match no pods, while an empty ({}) selector will select all pods within the namespace.
  final pulumi.Input<LabelSelectorPatch?>? selector,

  /// unhealthyPodEvictionPolicy defines the criteria for when unhealthy pods should be considered for eviction. Current implementation considers healthy pods, as pods that have status.conditions item with type="Ready",status="True".
  ///
  /// Valid policies are IfHealthyBudget and AlwaysAllow. If no policy is specified, the default behavior will be used, which corresponds to the IfHealthyBudget policy.
  ///
  /// IfHealthyBudget policy means that running pods (status.phase="Running"), but not yet healthy can be evicted only if the guarded application is not disrupted (status.currentHealthy is at least equal to status.desiredHealthy). Healthy pods will be subject to the PDB for eviction.
  ///
  /// AlwaysAllow policy means that all running pods (status.phase="Running"), but not yet healthy are considered disrupted and can be evicted regardless of whether the criteria in a PDB is met. This means perspective running pods of a disrupted application might not get a chance to become healthy. Healthy pods will be subject to the PDB for eviction.
  ///
  /// Additional policies may be added in the future. Clients making eviction decisions should disallow eviction of unhealthy pods if they encounter an unrecognized policy in this field.
  final pulumi.Input<String?>? unhealthyPodEvictionPolicy,
}) {
  /// Typed view of [maxUnavailable].
  pulumi.Output<pulumi.StringOrInt?>? get maxUnavailableValue =>
      maxUnavailable?.toOutput().apply<pulumi.StringOrInt?>(
        (value) => value == null ? null : pulumi.StringOrInt.fromValue(value),
      );

  /// Typed view of [minAvailable].
  pulumi.Output<pulumi.StringOrInt?>? get minAvailableValue =>
      minAvailable?.toOutput().apply<pulumi.StringOrInt?>(
        (value) => value == null ? null : pulumi.StringOrInt.fromValue(value),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxUnavailable': ?maxUnavailable,
      'minAvailable': ?minAvailable,
      'selector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelectorPatch,
            Map<String, dynamic>
          >(selector, (value) => value.toMap()),
      'unhealthyPodEvictionPolicy': ?unhealthyPodEvictionPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxUnavailable: pulumi.decodeOptionalInput(
        map['maxUnavailable'],
        (value) => value,
      ),
      minAvailable: pulumi.decodeOptionalInput(
        map['minAvailable'],
        (value) => value,
      ),
      selector: pulumi.decodeOptionalObjectInput(
        map['selector'],
        LabelSelectorPatch.fromMap,
      ),
      unhealthyPodEvictionPolicy: pulumi.decodeOptionalInput(
        map['unhealthyPodEvictionPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
