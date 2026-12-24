// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationRuleCriteriaResourceDetailsOther({
  required final pulumi.Input<String> comparison,

  /// The key of the map filter.
  required final pulumi.Input<String> key,
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comparison': comparison,
      'key': key,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comparison: pulumi.decodeInput(map['comparison'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
