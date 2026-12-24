// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_binding_response.dart';

/// Configuration for Binary Authorization.
class const BinaryAuthorizationResponseContainerV1beta1({
  /// This field is deprecated. Leave this unset and instead configure BinaryAuthorization using evaluation_mode. If evaluation_mode is set to anything other than EVALUATION_MODE_UNSPECIFIED, this field is ignored.
  required final pulumi.Input<bool> enabled,

  /// Mode of operation for binauthz policy evaluation. If unspecified, defaults to DISABLED.
  required final pulumi.Input<String> evaluationMode,

  /// Optional. Binauthz policies that apply to this cluster.
  required final pulumi.Input<List<PolicyBindingResponse>> policyBindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'evaluationMode': evaluationMode,
      'policyBindings':
          pulumi.Input.mapInputValue<
            List<PolicyBindingResponse>,
            List<Map<String, dynamic>>
          >(
            policyBindings,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyBindingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      evaluationMode: pulumi.decodeInput(
        map['evaluationMode'],
        pulumi.decodeString,
      ),
      policyBindings: pulumi.decodeInput(
        map['policyBindings'],
        (value) =>
            pulumi.decodeObjectList(value, PolicyBindingResponse.fromMap),
      ),
    );
  }
}
