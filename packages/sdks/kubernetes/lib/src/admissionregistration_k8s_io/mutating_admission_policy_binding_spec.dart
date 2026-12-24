// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'match_resources.dart';
import 'param_ref.dart';

/// MutatingAdmissionPolicyBindingSpec defines the specification of the MutatingAdmissionPolicyBinding.
class const MutatingAdmissionPolicyBindingSpec({
  /// matchResources limits what resources match this binding and may be mutated by it. Note that if matchResources matches a resource, the resource must also match a policy's matchConstraints and matchConditions before the resource may be mutated. When matchResources is unset, it does not constrain resource matching, and only the policy's matchConstraints and matchConditions must match for the resource to be mutated. Additionally, matchResources.resourceRules are optional and do not constraint matching when unset. Note that this is differs from MutatingAdmissionPolicy matchConstraints, where resourceRules are required. The CREATE, UPDATE and CONNECT operations are allowed.  The DELETE operation may not be matched. '*' matches CREATE, UPDATE and CONNECT.
  final pulumi.Input<MatchResources?>? matchResources,

  /// paramRef specifies the parameter resource used to configure the admission control policy. It should point to a resource of the type specified in spec.ParamKind of the bound MutatingAdmissionPolicy. If the policy specifies a ParamKind and the resource referred to by ParamRef does not exist, this binding is considered mis-configured and the FailurePolicy of the MutatingAdmissionPolicy applied. If the policy does not specify a ParamKind then this field is ignored, and the rules are evaluated without a param.
  final pulumi.Input<ParamRef?>? paramRef,

  /// policyName references a MutatingAdmissionPolicy name which the MutatingAdmissionPolicyBinding binds to. If the referenced resource does not exist, this binding is considered invalid and will be ignored Required.
  final pulumi.Input<String?>? policyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchResources':
          ?pulumi.Input.mapOptionalInputValue<
            MatchResources,
            Map<String, dynamic>
          >(matchResources, (value) => value.toMap()),
      'paramRef':
          ?pulumi.Input.mapOptionalInputValue<ParamRef, Map<String, dynamic>>(
            paramRef,
            (value) => value.toMap(),
          ),
      'policyName': ?policyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchResources: pulumi.decodeOptionalObjectInput(
        map['matchResources'],
        MatchResources.fromMap,
      ),
      paramRef: pulumi.decodeOptionalObjectInput(
        map['paramRef'],
        ParamRef.fromMap,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
    );
  }
}
