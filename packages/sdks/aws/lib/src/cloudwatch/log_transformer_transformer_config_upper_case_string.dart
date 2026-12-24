// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogTransformerTransformerConfigUpperCaseString({
  /// Specifies the keys of the fields to convert to uppercase.
  required final pulumi.Input<List<String>> withKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'withKeys': withKeys};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      withKeys: pulumi.decodeInput(
        map['withKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
