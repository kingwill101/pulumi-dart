// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Edifact message identifier.
class const EdifactMessageIdentifierResponse({
  /// The message id on which this envelope settings has to be applied.
  required final pulumi.Input<String> messageId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'messageId': messageId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageId: pulumi.decodeInput(map['messageId'], pulumi.decodeString),
    );
  }
}
