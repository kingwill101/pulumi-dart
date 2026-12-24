// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExportExportRefreshCadence({
  /// Frequency that data exports are updated. The export refreshes each time the source data updates, up to three times daily. Valid values `SYNCHRONOUS`.
  required final pulumi.Input<String> frequency,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'frequency': frequency};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
    );
  }
}
