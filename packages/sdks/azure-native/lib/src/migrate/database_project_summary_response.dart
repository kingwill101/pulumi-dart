// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The database project summary class.
class const DatabaseProjectSummaryResponse({
  /// Gets or sets the extended summary.
  final pulumi.Input<Map<String, String>?>? extendedSummary,

  /// Gets the Instance type.
  /// Expected value is 'Databases'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets the time when summary was last refreshed.
  final pulumi.Input<String?>? lastSummaryRefreshedTime,

  /// Gets or sets the state of refresh summary.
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
