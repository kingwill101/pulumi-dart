// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for Binary Authorization.
class const BinaryAuthorizationResponse({
  /// Mode of operation for binauthz policy evaluation. If unspecified, defaults to DISABLED.
  required final pulumi.Input<String> evaluationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'evaluationMode': evaluationMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluationMode: pulumi.decodeInput(
        map['evaluationMode'],
        pulumi.decodeString,
      ),
    );
  }
}
