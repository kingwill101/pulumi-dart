// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'binary_authorization_config_evaluation_mode.dart';
import 'policy_binding.dart';

/// BinaryAuthorizationConfig defines the fleet level configuration of binary authorization feature.
class const BinaryAuthorizationConfig({
  /// Optional. Mode of operation for binauthz policy evaluation.
  final pulumi.Input<BinaryAuthorizationConfigEvaluationMode?>? evaluationMode,

  /// Optional. Binauthz policies that apply to this cluster.
  final pulumi.Input<List<PolicyBinding>?>? policyBindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluationMode':
          ?pulumi.Input.mapOptionalInputValue<
            BinaryAuthorizationConfigEvaluationMode,
            String
          >(evaluationMode, (value) => value.wireValue),
      'policyBindings':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyBinding>,
            List<Map<String, dynamic>>
          >(
            policyBindings,
            (value) =>
                pulumi.Input.encodeList<PolicyBinding, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluationMode: pulumi.decodeEnumOptionalInput(
        map['evaluationMode'],
        BinaryAuthorizationConfigEvaluationMode.fromValue,
      ),
      policyBindings: pulumi.decodeOptionalInput(
        map['policyBindings'],
        (value) => pulumi.decodeObjectList(value, PolicyBinding.fromMap),
      ),
    );
  }
}
