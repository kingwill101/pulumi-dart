// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImportJobExecutionReportExecutionErrorFileValidationRowErrorArchiveErrorCsvError({
  /// (Output)
  /// The row number where the error was detected.
  final pulumi.Input<int?>? rowNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'rowNumber': ?rowNumber};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rowNumber: pulumi.decodeOptionalInput(map['rowNumber'], pulumi.decodeInt),
    );
  }
}
