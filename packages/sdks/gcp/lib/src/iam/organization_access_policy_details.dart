// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_access_policy_details_rule.dart';

class const OrganizationAccessPolicyDetails({
  /// A list of access policy rules.
  /// Structure is documented below.
  required final pulumi.Input<List<OrganizationAccessPolicyDetailsRule>> rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          pulumi.Input.mapInputValue<
            List<OrganizationAccessPolicyDetailsRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationAccessPolicyDetailsRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          OrganizationAccessPolicyDetailsRule.fromMap,
        ),
      ),
    );
  }
}
