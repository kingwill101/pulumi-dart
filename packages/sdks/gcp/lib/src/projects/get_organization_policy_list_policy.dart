// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_organization_policy_list_policy_allow.dart';
import 'get_organization_policy_list_policy_deny.dart';

class const GetOrganizationPolicyListPolicy({
  /// One or the other must be set.
  required final pulumi.Input<List<GetOrganizationPolicyListPolicyAllow>>
  allows,

  /// One or the other must be set.
  required final pulumi.Input<List<GetOrganizationPolicyListPolicyDeny>> denies,

  /// If set to true, the values from the effective Policy of the parent resource are inherited, meaning the values set in this Policy are added to the values inherited up the hierarchy.
  required final pulumi.Input<bool> inheritFromParent,

  /// The Google Cloud Console will try to default to a configuration that matches the value specified in this field.
  required final pulumi.Input<String> suggestedValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allows':
          pulumi.Input.mapInputValue<
            List<GetOrganizationPolicyListPolicyAllow>,
            List<Map<String, dynamic>>
          >(
            allows,
            (value) =>
                pulumi.Input.encodeList<
                  GetOrganizationPolicyListPolicyAllow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'denies':
          pulumi.Input.mapInputValue<
            List<GetOrganizationPolicyListPolicyDeny>,
            List<Map<String, dynamic>>
          >(
            denies,
            (value) =>
                pulumi.Input.encodeList<
                  GetOrganizationPolicyListPolicyDeny,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inheritFromParent': inheritFromParent,
      'suggestedValue': suggestedValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allows: pulumi.decodeInput(
        map['allows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOrganizationPolicyListPolicyAllow.fromMap,
        ),
      ),
      denies: pulumi.decodeInput(
        map['denies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOrganizationPolicyListPolicyDeny.fromMap,
        ),
      ),
      inheritFromParent: pulumi.decodeInput(
        map['inheritFromParent'],
        pulumi.decodeBool,
      ),
      suggestedValue: pulumi.decodeInput(
        map['suggestedValue'],
        pulumi.decodeString,
      ),
    );
  }
}
