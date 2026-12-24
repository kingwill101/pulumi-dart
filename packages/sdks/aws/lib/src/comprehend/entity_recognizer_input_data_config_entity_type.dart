// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EntityRecognizerInputDataConfigEntityType({
  /// An entity type to be matched by the Entity Recognizer.
  /// Cannot contain a newline (`\n`), carriage return (`\r`), or tab (`\t`).
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(type: pulumi.decodeInput(map['type'], pulumi.decodeString));
  }
}
