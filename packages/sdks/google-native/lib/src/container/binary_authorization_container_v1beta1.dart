// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'binary_authorization_evaluation_mode_container_v1beta1.dart';
import 'policy_binding.dart';

/// Configuration for Binary Authorization.
class const BinaryAuthorizationContainerV1beta1({
  /// This field is deprecated. Leave this unset and instead configure BinaryAuthorization using evaluation_mode. If evaluation_mode is set to anything other than EVALUATION_MODE_UNSPECIFIED, this field is ignored.
  final pulumi.Input<bool?>? enabled,

  /// Mode of operation for binauthz policy evaluation. If unspecified, defaults to DISABLED.
  final pulumi.Input<BinaryAuthorizationEvaluationModeContainerV1beta1?>?
  evaluationMode,

  /// Optional. Binauthz policies that apply to this cluster.
  final pulumi.Input<List<PolicyBinding>?>? policyBindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'evaluationMode':
          ?pulumi.Input.mapOptionalInputValue<
            BinaryAuthorizationEvaluationModeContainerV1beta1,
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
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      evaluationMode: pulumi.decodeEnumOptionalInput(
        map['evaluationMode'],
        BinaryAuthorizationEvaluationModeContainerV1beta1.fromValue,
      ),
      policyBindings: pulumi.decodeOptionalInput(
        map['policyBindings'],
        (value) => pulumi.decodeObjectList(value, PolicyBinding.fromMap),
      ),
    );
  }
}
