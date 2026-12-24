// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogTransformerTransformerConfigGrok({
  /// Specifies the grok pattern to match against the log event.
  required final pulumi.Input<String> match,

  /// Specifies the path to the field in the log event that has the comma separated values to be parsed. If omitted, the whole log message is processed.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'match': match, 'source': ?source};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      match: pulumi.decodeInput(map['match'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
