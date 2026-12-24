// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SparkJobPythonEntryResponse({
  /// [Required] Relative python file path for job entry point.
  required final pulumi.Input<String> file,

  /// Expected value is 'SparkJobPythonEntry'.
  required final pulumi.Input<String> sparkJobEntryType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'file': file,
      'sparkJobEntryType': sparkJobEntryType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      file: pulumi.decodeInput(map['file'], pulumi.decodeString),
      sparkJobEntryType: pulumi.decodeInput(
        map['sparkJobEntryType'],
        pulumi.decodeString,
      ),
    );
  }
}
