// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_binding_response.dart';

/// BinaryAuthorizationConfig defines the fleet level configuration of binary authorization feature.
class const BinaryAuthorizationConfigResponse({
  /// Optional. Mode of operation for binauthz policy evaluation.
  required final pulumi.Input<String> evaluationMode,

  /// Optional. Binauthz policies that apply to this cluster.
  required final pulumi.Input<List<PolicyBindingResponse>> policyBindings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
