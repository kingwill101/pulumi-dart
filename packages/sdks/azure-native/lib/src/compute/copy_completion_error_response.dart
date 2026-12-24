// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the error details if the background copy of a resource created via the CopyStart operation fails.
class const CopyCompletionErrorResponse({
  /// Indicates the error code if the background copy of a resource created via the CopyStart operation fails.
  required final pulumi.Input<String> errorCode,

  /// Indicates the error message if the background copy of a resource created via the CopyStart operation fails.
  required final pulumi.Input<String> errorMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': errorCode,
      'errorMessage': errorMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeString),
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
