// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The result of BigQuery export post scan action.
class const GoogleCloudDataplexV1DataQualityResultPostScanActionsResultBigQueryExportResultResponse({
  /// Additional information about the BigQuery exporting.
  required final pulumi.Input<String> message,

  /// Execution state for the BigQuery exporting.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'message': message, 'state': state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
