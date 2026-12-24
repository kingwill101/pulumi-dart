// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of TagCriterionPairForJob
class const TagCriterionPairForJobResponse({
  /// &lt;p&gt;The value for the tag key to use in the condition.&lt;/p&gt;
  final pulumi.Input<String?>? key,

  /// &lt;p&gt;The tag value to use in the condition.&lt;/p&gt;
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': ?key, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
