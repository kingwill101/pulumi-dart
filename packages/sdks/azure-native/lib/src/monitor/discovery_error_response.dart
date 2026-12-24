// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Error details for a failed discovery operation
class const DiscoveryErrorResponse({
  /// Additional context information, like resource IDs or query details
  required final pulumi.Input<List<String>> context,

  /// Error message
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'context': context, 'message': message};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeInput(
        map['context'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
