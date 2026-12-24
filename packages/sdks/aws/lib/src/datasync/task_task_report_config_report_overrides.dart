// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TaskTaskReportConfigReportOverrides({
  /// Specifies the level of reporting for the files, objects, and directories that DataSync attempted to delete in your destination location. This only applies if you configure your task to delete data in the destination that isn't in the source. Valid values: `ERRORS_ONLY` and `SUCCESSES_AND_ERRORS`.
  final pulumi.Input<String?>? deletedOverride,

  /// Specifies the level of reporting for the files, objects, and directories that DataSync attempted to skip during your transfer. Valid values: `ERRORS_ONLY` and `SUCCESSES_AND_ERRORS`.
  final pulumi.Input<String?>? skippedOverride,

  /// Specifies the level of reporting for the files, objects, and directories that DataSync attempted to transfer. Valid values: `ERRORS_ONLY` and `SUCCESSES_AND_ERRORS`.
  final pulumi.Input<String?>? transferredOverride,

  /// Specifies the level of reporting for the files, objects, and directories that DataSync attempted to verify at the end of your transfer. Valid values: `ERRORS_ONLY` and `SUCCESSES_AND_ERRORS`.
  ///
  /// &gt; **NOTE:** If any `reportOverrides` are set to the same value as `task_report_config.report_level`, they will always be flagged as changed. Only set overrides to a value that differs from `task_report_config.report_level`.
  final pulumi.Input<String?>? verifiedOverride,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletedOverride': ?deletedOverride,
      'skippedOverride': ?skippedOverride,
      'transferredOverride': ?transferredOverride,
      'verifiedOverride': ?verifiedOverride,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletedOverride: pulumi.decodeOptionalInput(
        map['deletedOverride'],
        pulumi.decodeString,
      ),
      skippedOverride: pulumi.decodeOptionalInput(
        map['skippedOverride'],
        pulumi.decodeString,
      ),
      transferredOverride: pulumi.decodeOptionalInput(
        map['transferredOverride'],
        pulumi.decodeString,
      ),
      verifiedOverride: pulumi.decodeOptionalInput(
        map['verifiedOverride'],
        pulumi.decodeString,
      ),
    );
  }
}
