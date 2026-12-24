// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogTransformerTransformerConfigParseJson({
  /// Specifies the location to put the parsed key value pair into. If omitted, it will be placed under the root node.
  final pulumi.Input<String?>? destination,

  /// Specifies the path to the field in the log event that will be parsed. Defaults to `@message`.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'destination': ?destination, 'source': ?source};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
