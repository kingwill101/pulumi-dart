// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'posture_policy_set_policy.dart';

class const PosturePolicySet({
  /// Description of the policy set.
  final pulumi.Input<String?>? description,

  /// List of security policy
  /// Structure is documented below.
  required final pulumi.Input<List<PosturePolicySetPolicy>> policies,

  /// ID of the policy set.
  required final pulumi.Input<String> policySetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'policies':
          pulumi.Input.mapInputValue<
            List<PosturePolicySetPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  PosturePolicySetPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policySetId': policySetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      policies: pulumi.decodeInput(
        map['policies'],
        (value) =>
            pulumi.decodeObjectList(value, PosturePolicySetPolicy.fromMap),
      ),
      policySetId: pulumi.decodeInput(map['policySetId'], pulumi.decodeString),
    );
  }
}
