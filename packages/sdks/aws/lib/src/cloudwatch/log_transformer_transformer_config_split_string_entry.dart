// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogTransformerTransformerConfigSplitStringEntry({
  /// Specifies the separator characters to split the string entry on.
  required final pulumi.Input<String> delimiter,

  /// Specifies the key to modify.
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'delimiter': delimiter, 'source': source};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delimiter: pulumi.decodeInput(map['delimiter'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}
