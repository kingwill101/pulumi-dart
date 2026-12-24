// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PosturePolicySetPolicyComplianceStandard({
  /// Mapping of security controls for the policy.
  final pulumi.Input<String?>? control,

  /// Mapping of compliance standards for the policy.
  final pulumi.Input<String?>? standard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'control': ?control, 'standard': ?standard};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      control: pulumi.decodeOptionalInput(map['control'], pulumi.decodeString),
      standard: pulumi.decodeOptionalInput(
        map['standard'],
        pulumi.decodeString,
      ),
    );
  }
}
