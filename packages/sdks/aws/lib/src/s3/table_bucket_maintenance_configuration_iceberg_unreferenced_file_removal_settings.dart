// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableBucketMaintenanceConfigurationIcebergUnreferencedFileRemovalSettings({
  /// Data objects marked for deletion are deleted after this many days. Must be at least `1`.
  required final pulumi.Input<int> nonCurrentDays,

  /// Unreferenced data objects are marked for deletion after this many days. Must be at least `1`.
  required final pulumi.Input<int> unreferencedDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nonCurrentDays': nonCurrentDays,
      'unreferencedDays': unreferencedDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nonCurrentDays: pulumi.decodeInput(
        map['nonCurrentDays'],
        pulumi.decodeInt,
      ),
      unreferencedDays: pulumi.decodeInput(
        map['unreferencedDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
