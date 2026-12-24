// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Synapse notebook reference type.
class const SynapseNotebookReference({
  /// Reference notebook name. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> referenceName,

  /// Synapse notebook reference type.
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'referenceName': referenceName, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referenceName: pulumi.decodeInput(map['referenceName'], (value) => value),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
