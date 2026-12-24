// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// KPI Resource Health Details
class const KPIResourceHealthDetails({
  /// Resource Health Status
  final pulumi.Input<dynamic>? resourceHealthStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceHealthStatus': ?resourceHealthStatus};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceHealthStatus: pulumi.decodeOptionalInput(
        map['resourceHealthStatus'],
        (value) => value,
      ),
    );
  }
}
