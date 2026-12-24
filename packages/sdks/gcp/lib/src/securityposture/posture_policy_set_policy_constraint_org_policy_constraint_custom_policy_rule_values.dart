// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PosturePolicySetPolicyConstraintOrgPolicyConstraintCustomPolicyRuleValues({
  /// List of values allowed at this resource.
  final pulumi.Input<List<String>?>? allowedValues,

  /// List of values denied at this resource.
  final pulumi.Input<List<String>?>? deniedValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValues': ?allowedValues,
      'deniedValues': ?deniedValues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValues: pulumi.decodeOptionalInput(
        map['allowedValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deniedValues: pulumi.decodeOptionalInput(
        map['deniedValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
