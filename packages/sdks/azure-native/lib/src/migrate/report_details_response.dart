// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Business case report details.
class const ReportDetailsResponse({
  /// Report status.
  required final pulumi.Input<String> reportStatus,

  /// Report type.
  required final pulumi.Input<String> reportType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reportStatus': reportStatus,
      'reportType': reportType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reportStatus: pulumi.decodeInput(
        map['reportStatus'],
        pulumi.decodeString,
      ),
      reportType: pulumi.decodeInput(map['reportType'], pulumi.decodeString),
    );
  }
}
