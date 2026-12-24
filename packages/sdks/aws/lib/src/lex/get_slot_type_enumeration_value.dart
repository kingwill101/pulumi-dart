// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSlotTypeEnumerationValue({
  required final pulumi.Input<List<String>> synonyms,
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'synonyms': synonyms, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      synonyms: pulumi.decodeInput(
        map['synonyms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
