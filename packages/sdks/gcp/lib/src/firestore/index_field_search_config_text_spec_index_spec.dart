// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IndexFieldSearchConfigTextSpecIndexSpec({
  /// Ways to index the text field value.
  final pulumi.Input<String?>? indexType,

  /// How to match the text field value.
  final pulumi.Input<String?>? matchType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'indexType': ?indexType, 'matchType': ?matchType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indexType: pulumi.decodeOptionalInput(
        map['indexType'],
        pulumi.decodeString,
      ),
      matchType: pulumi.decodeOptionalInput(
        map['matchType'],
        pulumi.decodeString,
      ),
    );
  }
}
