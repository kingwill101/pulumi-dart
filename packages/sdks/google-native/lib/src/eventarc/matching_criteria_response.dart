// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Matches events based on exact matches on the CloudEvents attributes.
class const MatchingCriteriaResponse({
  /// The name of a CloudEvents attribute. Currently, only a subset of attributes can be specified. All triggers MUST provide a matching criteria for the 'type' attribute.
  required final pulumi.Input<String> attribute,

  /// The value for the attribute.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attribute': attribute, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attribute: pulumi.decodeInput(map['attribute'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
