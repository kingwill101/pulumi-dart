// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ParserExtensionDynamicParsingOptedField({
  /// Path of the log field.
  final pulumi.Input<String?>? path,

  /// Sample value of the log field.
  final pulumi.Input<String?>? sampleValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': ?path, 'sampleValue': ?sampleValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      sampleValue: pulumi.decodeOptionalInput(
        map['sampleValue'],
        pulumi.decodeString,
      ),
    );
  }
}
