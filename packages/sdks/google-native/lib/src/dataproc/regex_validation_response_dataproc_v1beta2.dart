// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Validation based on regular expressions.
class const RegexValidationResponseDataprocV1beta2({
  /// RE2 regular expressions used to validate the parameter's value. The value must match the regex in its entirety (substring matches are not sufficient).
  required final pulumi.Input<List<String>> regexes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'regexes': regexes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regexes: pulumi.decodeInput(
        map['regexes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
