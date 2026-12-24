// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Detailed errors.
class const CustomHostnameAnalysisResultResponseDetails({
  /// Standardized string to programmatically identify the error.
  required final pulumi.Input<String> code,

  /// Detailed error description and debugging information.
  required final pulumi.Input<String> message,

  /// Detailed error description and debugging information.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'message': message,
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
