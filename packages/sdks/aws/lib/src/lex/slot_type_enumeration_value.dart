// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SlotTypeEnumerationValue({
  /// Additional values related to the slot type value. Each item must be less than or equal to 140 characters in length.
  final pulumi.Input<List<String>?>? synonyms,

  /// The value of the slot type. Must be less than or equal to 140 characters in length.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'synonyms': ?synonyms, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      synonyms: pulumi.decodeOptionalInput(
        map['synonyms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
