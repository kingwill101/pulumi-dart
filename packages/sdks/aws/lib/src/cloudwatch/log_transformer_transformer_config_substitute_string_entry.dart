// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogTransformerTransformerConfigSubstituteStringEntry({
  /// Specifies the regular expression string to be replaced.
  required final pulumi.Input<String> from,

  /// Specifies the key to modify.
  required final pulumi.Input<String> source,

  /// Specifies the string to be substituted for each match of `from`.
  required final pulumi.Input<String> to,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'from': from, 'source': source, 'to': to};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      from: pulumi.decodeInput(map['from'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      to: pulumi.decodeInput(map['to'], pulumi.decodeString),
    );
  }
}
