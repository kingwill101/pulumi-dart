// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_policy_list_policy_allow.dart';
import 'organization_policy_list_policy_deny.dart';

class const OrganizationPolicyListPolicy({
  /// Exactly one of `allow` or `deny` must be set. Structure is documented below.
  final pulumi.Input<OrganizationPolicyListPolicyAllow?>? allow,

  /// Exactly one of `allow` or `deny` must be set. Structure is documented below.
  final pulumi.Input<OrganizationPolicyListPolicyDeny?>? deny,

  /// If set to true, the values from the effective Policy of the parent resource
  /// are inherited, meaning the values set in this Policy are added to the values inherited up the hierarchy.
  ///
  /// &lt;a name="nestedAllowOrDeny"&gt;&lt;/a&gt;The `allow` or `deny` blocks support:
  final pulumi.Input<bool?>? inheritFromParent,

  /// The Google Cloud Console will try to default to a configuration that matches the value specified in this field.
  final pulumi.Input<String?>? suggestedValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allow':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationPolicyListPolicyAllow,
            Map<String, dynamic>
          >(allow, (value) => value.toMap()),
      'deny':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationPolicyListPolicyDeny,
            Map<String, dynamic>
          >(deny, (value) => value.toMap()),
      'inheritFromParent': ?inheritFromParent,
      'suggestedValue': ?suggestedValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allow: pulumi.decodeOptionalObjectInput(
        map['allow'],
        OrganizationPolicyListPolicyAllow.fromMap,
      ),
      deny: pulumi.decodeOptionalObjectInput(
        map['deny'],
        OrganizationPolicyListPolicyDeny.fromMap,
      ),
      inheritFromParent: pulumi.decodeOptionalInput(
        map['inheritFromParent'],
        pulumi.decodeBool,
      ),
      suggestedValue: pulumi.decodeOptionalInput(
        map['suggestedValue'],
        pulumi.decodeString,
      ),
    );
  }
}
