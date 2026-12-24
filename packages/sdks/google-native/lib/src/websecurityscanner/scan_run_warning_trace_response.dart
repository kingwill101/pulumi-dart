// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Output only. Defines a warning trace message for ScanRun. Warning traces provide customers with useful information that helps make the scanning process more effective.
class const ScanRunWarningTraceResponse({
  /// Indicates the warning code.
  required final pulumi.Input<String> code,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(code: pulumi.decodeInput(map['code'], pulumi.decodeString));
  }
}
