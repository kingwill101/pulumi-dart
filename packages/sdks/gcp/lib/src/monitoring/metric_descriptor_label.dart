// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetricDescriptorLabel({
  /// A human-readable description for the label.
  final pulumi.Input<String?>? description,

  /// The key for this label. The key must not exceed 100 characters. The first character of the key must be an upper- or lower-case letter, the remaining characters must be letters, digits or underscores, and the key must match the regular expression [a-zA-Z][a-zA-Z0-9_]*
  required final pulumi.Input<String> key,

  /// The type of data that can be assigned to the label.
  /// Default value is `STRING`.
  /// Possible values are: `STRING`, `BOOL`, `INT64`.
  final pulumi.Input<String?>? valueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'key': key,
      'valueType': ?valueType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      valueType: pulumi.decodeOptionalInput(
        map['valueType'],
        pulumi.decodeString,
      ),
    );
  }
}
