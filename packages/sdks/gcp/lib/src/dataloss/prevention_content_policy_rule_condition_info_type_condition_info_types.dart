// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionContentPolicyRuleConditionInfoTypeConditionInfoTypes({
  /// List of info type names.
  required final pulumi.Input<List<String>> infoTypeNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'infoTypeNames': infoTypeNames};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infoTypeNames: pulumi.decodeInput(
        map['infoTypeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
