// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'binary_authorization_config_evaluation_mode_gkehub_v1alpha.dart';
import 'policy_binding_gkehub_v1alpha.dart';

/// BinaryAuthorizationConfig defines the fleet level configuration of binary authorization feature.
class const BinaryAuthorizationConfigGkehubV1alpha({
  /// Optional. Mode of operation for binauthz policy evaluation.
  final pulumi.Input<BinaryAuthorizationConfigEvaluationModeGkehubV1alpha?>?
  evaluationMode,

  /// Optional. Binauthz policies that apply to this cluster.
  final pulumi.Input<List<PolicyBindingGkehubV1alpha>?>? policyBindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluationMode':
          ?pulumi.Input.mapOptionalInputValue<
            BinaryAuthorizationConfigEvaluationModeGkehubV1alpha,
            String
          >(evaluationMode, (value) => value.wireValue),
      'policyBindings':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyBindingGkehubV1alpha>,
            List<Map<String, dynamic>>
          >(
            policyBindings,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyBindingGkehubV1alpha,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluationMode: pulumi.decodeEnumOptionalInput(
        map['evaluationMode'],
        BinaryAuthorizationConfigEvaluationModeGkehubV1alpha.fromValue,
      ),
      policyBindings: pulumi.decodeOptionalInput(
        map['policyBindings'],
        (value) =>
            pulumi.decodeObjectList(value, PolicyBindingGkehubV1alpha.fromMap),
      ),
    );
  }
}
