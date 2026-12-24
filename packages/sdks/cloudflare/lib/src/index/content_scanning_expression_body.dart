// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContentScanningExpressionBody({
  /// Defines the custom content extraction expression used to reach content objects in the request.
  required final pulumi.Input<String> payload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'payload': payload};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      payload: pulumi.decodeInput(map['payload'], pulumi.decodeString),
    );
  }
}
