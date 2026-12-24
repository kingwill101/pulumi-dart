// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Class representing the servers project summary.
class const ServersProjectSummaryResponse({
  /// Gets or sets the count of entities assessed.
  final pulumi.Input<int?>? assessedCount,

  /// Gets or sets the count of entities discovered.
  final pulumi.Input<int?>? discoveredCount,

  /// Gets or sets the extended summary.
  final pulumi.Input<Map<String, String>?>? extendedSummary,

  /// Gets the Instance type.
  /// Expected value is 'Servers'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets the time when summary was last refreshed.
  final pulumi.Input<String?>? lastSummaryRefreshedTime,

  /// Gets or sets the count of entities migrated.
  final pulumi.Input<int?>? migratedCount,

  /// Gets or sets the state of refresh summary.
  final pulumi.Input<String?>? refreshSummaryState,

  /// Gets or sets the count of entities being replicated.
  final pulumi.Input<int?>? replicatingCount,

  /// Gets or sets the count of entities test migrated.
  final pulumi.Input<int?>? testMigratedCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessedCount': ?assessedCount,
      'discoveredCount': ?discoveredCount,
      'extendedSummary': ?extendedSummary,
      'instanceType': instanceType,
      'lastSummaryRefreshedTime': ?lastSummaryRefreshedTime,
      'migratedCount': ?migratedCount,
      'refreshSummaryState': ?refreshSummaryState,
      'replicatingCount': ?replicatingCount,
      'testMigratedCount': ?testMigratedCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessedCount: pulumi.decodeOptionalInput(
        map['assessedCount'],
        pulumi.decodeInt,
      ),
      discoveredCount: pulumi.decodeOptionalInput(
        map['discoveredCount'],
        pulumi.decodeInt,
      ),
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
      migratedCount: pulumi.decodeOptionalInput(
        map['migratedCount'],
        pulumi.decodeInt,
      ),
      refreshSummaryState: pulumi.decodeOptionalInput(
        map['refreshSummaryState'],
        pulumi.decodeString,
      ),
      replicatingCount: pulumi.decodeOptionalInput(
        map['replicatingCount'],
        pulumi.decodeInt,
      ),
      testMigratedCount: pulumi.decodeOptionalInput(
        map['testMigratedCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
