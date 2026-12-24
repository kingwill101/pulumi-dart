// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Migration validation report result, contains the url for downloading the generated report.
class const MigrationReportResultResponse({
  /// Migration validation result identifier
  final pulumi.Input<String?>? id,

  /// The url of the report.
  final pulumi.Input<String?>? reportUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'reportUrl': ?reportUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      reportUrl: pulumi.decodeOptionalInput(
        map['reportUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
