// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SAP instance specific performance data for native discovery.
class const NativePerformanceDataResponse({
  /// The data source for this resource.
  /// Expected value is 'Native'.
  required final pulumi.Input<String> dataSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataSource': dataSource};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSource: pulumi.decodeInput(map['dataSource'], pulumi.decodeString),
    );
  }
}
