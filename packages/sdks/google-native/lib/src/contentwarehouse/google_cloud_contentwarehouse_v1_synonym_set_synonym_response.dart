// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a list of words given by the customer All these words are synonyms of each other.
class const GoogleCloudContentwarehouseV1SynonymSetSynonymResponse({
  /// For example: sale, invoice, bill, order
  required final pulumi.Input<List<String>> words,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'words': words};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      words: pulumi.decodeInput(
        map['words'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
