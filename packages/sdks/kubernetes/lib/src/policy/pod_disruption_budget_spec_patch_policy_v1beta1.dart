import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/label_selector_patch.dart';

/// PodDisruptionBudgetSpec is a description of a PodDisruptionBudget.
class const PodDisruptionBudgetSpecPatchPolicyV1beta1({
  /// An eviction is allowed if at most "maxUnavailable" pods selected by "selector" are unavailable after the eviction, i.e. even in absence of the evicted pod. For example, one can prevent all voluntary evictions by specifying 0. This is a mutually exclusive setting with "minAvailable".
  final pulumi.Input<dynamic>? maxUnavailable,

  /// An eviction is allowed if at least "minAvailable" pods selected by "selector" will still be available after the eviction, i.e. even in the absence of the evicted pod.  So for example you can prevent all voluntary evictions by specifying "100%".
  final pulumi.Input<dynamic>? minAvailable,

  /// Label query over pods whose evictions are managed by the disruption budget.
  final pulumi.Input<LabelSelectorPatch?>? selector,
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
    );
  }
}
