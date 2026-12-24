// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TagRulesMetricRuleFilteringTag({
  /// Action of the filtering tag. Possible values are `Include` and `Exclude`.
  required final pulumi.Input<String> action,

  /// Name of the filtering tag.
  required final pulumi.Input<String> name,

  /// Value of the filtering tag.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': action, 'name': name, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
