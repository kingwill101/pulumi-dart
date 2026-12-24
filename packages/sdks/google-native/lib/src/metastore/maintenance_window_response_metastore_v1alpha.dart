// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Maintenance window. This specifies when Dataproc Metastore may perform system maintenance operation to the service.
class const MaintenanceWindowResponseMetastoreV1alpha({
  /// The day of week, when the window starts.
  required final pulumi.Input<String> dayOfWeek,

  /// The hour of day (0-23) when the window starts.
  required final pulumi.Input<int> hourOfDay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dayOfWeek': dayOfWeek, 'hourOfDay': hourOfDay};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      hourOfDay: pulumi.decodeInput(map['hourOfDay'], pulumi.decodeInt),
    );
  }
}
