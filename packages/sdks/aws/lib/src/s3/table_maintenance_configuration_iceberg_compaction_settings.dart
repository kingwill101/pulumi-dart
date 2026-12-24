// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableMaintenanceConfigurationIcebergCompactionSettings({
  /// Data objects smaller than this size may be combined with others to improve query performance. Must be between `64` and `512`.
  required final pulumi.Input<int> targetFileSizeMb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetFileSizeMb': targetFileSizeMb};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetFileSizeMb: pulumi.decodeInput(
        map['targetFileSizeMb'],
        pulumi.decodeInt,
      ),
    );
  }
}
