// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LfTagExpressionExpression({
  /// The key-name for the LF-Tag.
  required final pulumi.Input<String> tagKey,

  /// A list of possible values for the LF-Tag
  required final pulumi.Input<List<String>> tagValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tagKey': tagKey, 'tagValues': tagValues};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tagKey: pulumi.decodeInput(map['tagKey'], pulumi.decodeString),
      tagValues: pulumi.decodeInput(
        map['tagValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
