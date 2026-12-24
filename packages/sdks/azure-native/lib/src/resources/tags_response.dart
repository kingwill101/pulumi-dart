// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A dictionary of name and value pairs.
class const TagsResponse({final pulumi.Input<Map<String, String>?>? tags}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tags': ?tags};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
