// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImageVersionHookMicrovmImageHook({
  /// Whether the ready hook is `ENABLED` or `DISABLED`.
  required final pulumi.Input<String> ready,

  /// Maximum time in seconds for the ready hook to complete.
  required final pulumi.Input<int> readyTimeoutInSeconds,

  /// Whether the validate hook is `ENABLED` or `DISABLED`.
  required final pulumi.Input<String> validate,

  /// Maximum time in seconds for the validate hook to complete.
  required final pulumi.Input<int> validateTimeoutInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ready': ready,
      'readyTimeoutInSeconds': readyTimeoutInSeconds,
      'validate': validate,
      'validateTimeoutInSeconds': validateTimeoutInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ready: pulumi.decodeInput(map['ready'], pulumi.decodeString),
      readyTimeoutInSeconds: pulumi.decodeInput(
        map['readyTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      validate: pulumi.decodeInput(map['validate'], pulumi.decodeString),
      validateTimeoutInSeconds: pulumi.decodeInput(
        map['validateTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
