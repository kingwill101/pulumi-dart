// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogTransformerTransformerConfigParseCloudfront({
  /// Specifies the source field to be parsed. The only allowed value is `@message`. If omitted, the whole log message is processed.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'source': ?source};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
