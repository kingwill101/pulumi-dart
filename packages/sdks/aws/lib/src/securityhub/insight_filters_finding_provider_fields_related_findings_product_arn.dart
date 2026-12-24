// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightFiltersFindingProviderFieldsRelatedFindingsProductArn({
  required final pulumi.Input<String> comparison,
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'comparison': comparison, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comparison: pulumi.decodeInput(map['comparison'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
