// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataExportDataExportStatus({
  /// (Output)
  /// Indicates whether the data export is filtered by RBAC.
  final pulumi.Input<bool?>? dataRbacFiltered,

  /// (Output)
  /// The error message if the stage is FINISHED_FAILURE.
  final pulumi.Input<String?>? error,

  /// (Output)
  /// List of exported glob patterns.
  final pulumi.Input<List<String>?>? exportedGlobPatterns,

  /// (Output)
  /// The stage/status of a given data export request.
  final pulumi.Input<String?>? stage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataRbacFiltered': ?dataRbacFiltered,
      'error': ?error,
      'exportedGlobPatterns': ?exportedGlobPatterns,
      'stage': ?stage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataRbacFiltered: pulumi.decodeOptionalInput(
        map['dataRbacFiltered'],
        pulumi.decodeBool,
      ),
      error: pulumi.decodeOptionalInput(map['error'], pulumi.decodeString),
      exportedGlobPatterns: pulumi.decodeOptionalInput(
        map['exportedGlobPatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      stage: pulumi.decodeOptionalInput(map['stage'], pulumi.decodeString),
    );
  }
}
