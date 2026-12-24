// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImportJobExecutionReportExecutionErrorFileValidationRowErrorXlsxError({
  /// (Output)
  /// The row number where the error was detected.
  final pulumi.Input<int?>? rowNumber,

  /// (Output)
  /// The name of the sheet where the error was detected.
  final pulumi.Input<String?>? sheet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'rowNumber': ?rowNumber, 'sheet': ?sheet};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rowNumber: pulumi.decodeOptionalInput(map['rowNumber'], pulumi.decodeInt),
      sheet: pulumi.decodeOptionalInput(map['sheet'], pulumi.decodeString),
    );
  }
}
