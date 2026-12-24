// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Rule definition parameters.
class const RuleDefinitionResponse({
  /// The minimum delay in seconds before bin processing.
  final pulumi.Input<int?>? binDelay,

  /// Scheduled window in minutes. Allowed values: 20, 30, 60, 120, 180, 360, 720, 1440.
  final pulumi.Input<int?>? binSize,

  /// The start time (UTC) when Summary rule execution starts.
  final pulumi.Input<String?>? binStartTime,

  /// The destination table used for the Summary rule results.
  final pulumi.Input<String?>? destinationTable,

  /// Summary rule query.
  final pulumi.Input<String?>? query,

  /// The time cursor used in Summary rules bins processing, e.g. TimeGenerated.
  final pulumi.Input<String?>? timeSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'binDelay': ?binDelay,
      'binSize': ?binSize,
      'binStartTime': ?binStartTime,
      'destinationTable': ?destinationTable,
      'query': ?query,
      'timeSelector': ?timeSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      binDelay: pulumi.decodeOptionalInput(map['binDelay'], pulumi.decodeInt),
      binSize: pulumi.decodeOptionalInput(map['binSize'], pulumi.decodeInt),
      binStartTime: pulumi.decodeOptionalInput(
        map['binStartTime'],
        pulumi.decodeString,
      ),
      destinationTable: pulumi.decodeOptionalInput(
        map['destinationTable'],
        pulumi.decodeString,
      ),
      query: pulumi.decodeOptionalInput(map['query'], pulumi.decodeString),
      timeSelector: pulumi.decodeOptionalInput(
        map['timeSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
