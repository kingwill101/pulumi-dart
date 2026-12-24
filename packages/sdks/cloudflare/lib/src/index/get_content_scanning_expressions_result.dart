// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetContentScanningExpressionsResult({
  /// Defines the unique ID for this Content Scanning custom expression.
  required final pulumi.Input<String> id,

  /// Defines the custom content extraction expression used to reach content objects in the request.
  required final pulumi.Input<String> payload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'payload': payload};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      payload: pulumi.decodeInput(map['payload'], pulumi.decodeString),
    );
  }
}
