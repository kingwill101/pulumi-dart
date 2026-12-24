// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const R2DataCatalogMaintenanceConfigCompaction({
  /// Specifies the state of maintenance operations.
  /// Available values: "enabled", "disabled".
  final pulumi.Input<String?>? state,

  /// Sets the target file size for compaction in megabytes. Defaults to "128".
  /// Available values: "64", "128", "256", "512".
  final pulumi.Input<String?>? targetSizeMb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'state': ?state, 'targetSizeMb': ?targetSizeMb};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      targetSizeMb: pulumi.decodeOptionalInput(
        map['targetSizeMb'],
        pulumi.decodeString,
      ),
    );
  }
}
