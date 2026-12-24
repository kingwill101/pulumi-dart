// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Summary of what was modified during a transformation.
class const GooglePrivacyDlpV2DeidentifyDataSourceStatsResponse({
  /// Number of successfully applied transformations.
  required final pulumi.Input<String> transformationCount,

  /// Number of errors encountered while trying to apply transformations.
  required final pulumi.Input<String> transformationErrorCount,

  /// Total size in bytes that were transformed in some way.
  required final pulumi.Input<String> transformedBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transformationCount': transformationCount,
      'transformationErrorCount': transformationErrorCount,
      'transformedBytes': transformedBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      transformationCount: pulumi.decodeInput(
        map['transformationCount'],
        pulumi.decodeString,
      ),
      transformationErrorCount: pulumi.decodeInput(
        map['transformationErrorCount'],
        pulumi.decodeString,
      ),
      transformedBytes: pulumi.decodeInput(
        map['transformedBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
