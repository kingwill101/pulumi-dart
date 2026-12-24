// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'principal_access_boundary_policy_details_rule.dart';

class const PrincipalAccessBoundaryPolicyDetails({
  /// The version number that indicates which Google Cloud services
  /// are included in the enforcement (e.g. \"latest\", \"1\", ...). If empty, the
  /// PAB policy version will be set to the current latest version, and this version
  /// won't get updated when new versions are released.
  final pulumi.Input<String?>? enforcementVersion,

  /// A list of principal access boundary policy rules. The number of rules in a policy is limited to 500.
  /// Structure is documented below.
  required final pulumi.Input<List<PrincipalAccessBoundaryPolicyDetailsRule>>
  rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enforcementVersion': ?enforcementVersion,
      'rules':
          pulumi.Input.mapInputValue<
            List<PrincipalAccessBoundaryPolicyDetailsRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  PrincipalAccessBoundaryPolicyDetailsRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforcementVersion: pulumi.decodeOptionalInput(
        map['enforcementVersion'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          PrincipalAccessBoundaryPolicyDetailsRule.fromMap,
        ),
      ),
    );
  }
}
