// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Project summary.
class const ProjectSummaryResponse({
  /// Extended summary.
  final pulumi.Input<Map<String, String>?>? extendedSummary,

  /// Instance type.
  required final pulumi.Input<String> instanceType,

  /// Last summary refresh time.
  final pulumi.Input<String?>? lastSummaryRefreshedTime,

  /// Refresh summary state.
  final pulumi.Input<String?>? refreshSummaryState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedSummary': ?extendedSummary,
      'instanceType': instanceType,
      'lastSummaryRefreshedTime': ?lastSummaryRefreshedTime,
      'refreshSummaryState': ?refreshSummaryState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedSummary: pulumi.decodeOptionalInput(
        map['extendedSummary'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      lastSummaryRefreshedTime: pulumi.decodeOptionalInput(
        map['lastSummaryRefreshedTime'],
        pulumi.decodeString,
      ),
      refreshSummaryState: pulumi.decodeOptionalInput(
        map['refreshSummaryState'],
        pulumi.decodeString,
      ),
    );
  }
}
