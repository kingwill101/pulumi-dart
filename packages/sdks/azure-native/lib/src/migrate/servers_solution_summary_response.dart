// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Class representing the servers solution summary.
class const ServersSolutionSummaryResponse({
  /// Gets or sets the count of servers assessed.
  final pulumi.Input<int?>? assessedCount,

  /// Gets or sets the count of servers discovered.
  final pulumi.Input<int?>? discoveredCount,

  /// Gets the Instance type.
  /// Expected value is 'Servers'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets the count of servers migrated.
  final pulumi.Input<int?>? migratedCount,

  /// Gets or sets the count of servers being replicated.
  final pulumi.Input<int?>? replicatingCount,

  /// Gets or sets the count of servers test migrated.
  final pulumi.Input<int?>? testMigratedCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessedCount': ?assessedCount,
      'discoveredCount': ?discoveredCount,
      'instanceType': instanceType,
      'migratedCount': ?migratedCount,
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
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      migratedCount: pulumi.decodeOptionalInput(
        map['migratedCount'],
        pulumi.decodeInt,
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
