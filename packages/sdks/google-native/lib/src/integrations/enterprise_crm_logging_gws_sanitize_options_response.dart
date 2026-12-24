// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identifies whether a field contains, or may contain, PII or sensitive data, and how to sanitize the field if it does. If a field's privacy type cannot be determined then it is sanitized (e.g., scrubbed). The specific sanitizer implementation is determined by run-time configuration and environment options (e.g., prod vs. qa). next_id: 5
class const EnterpriseCrmLoggingGwsSanitizeOptionsResponse({
  /// If true, the value has already been sanitized and needs no further sanitization. For instance, a D3 customer id is already an obfuscated entity and *might not* need further sanitization.
  required final pulumi.Input<bool> isAlreadySanitized,

  /// To which type(s) of logs the sanitize options apply.
  required final pulumi.Input<List<String>> logType,
  required final pulumi.Input<String> privacy,
  required final pulumi.Input<String> sanitizeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isAlreadySanitized': isAlreadySanitized,
      'logType': logType,
      'privacy': privacy,
      'sanitizeType': sanitizeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isAlreadySanitized: pulumi.decodeInput(
        map['isAlreadySanitized'],
        pulumi.decodeBool,
      ),
      logType: pulumi.decodeInput(
        map['logType'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privacy: pulumi.decodeInput(map['privacy'], pulumi.decodeString),
      sanitizeType: pulumi.decodeInput(
        map['sanitizeType'],
        pulumi.decodeString,
      ),
    );
  }
}
