// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SAP instance specific performance data for Excel import.
class const ExcelPerformanceDataResponse({
  /// The data source for this resource.
  /// Expected value is 'Excel'.
  required final pulumi.Input<String> dataSource,

  /// Provide the max CPU percentage load on the server. Omit the percentage symbol while filling this value.
  required final pulumi.Input<int> maxCpuLoad,

  /// Provide the source Database size in GB. Applicable only if SAP instance type for this server instance is 'DB'.
  required final pulumi.Input<int> totalSourceDbSizeGB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSource': dataSource,
      'maxCpuLoad': maxCpuLoad,
      'totalSourceDbSizeGB': totalSourceDbSizeGB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSource: pulumi.decodeInput(map['dataSource'], pulumi.decodeString),
      maxCpuLoad: pulumi.decodeInput(map['maxCpuLoad'], pulumi.decodeInt),
      totalSourceDbSizeGB: pulumi.decodeInput(
        map['totalSourceDbSizeGB'],
        pulumi.decodeInt,
      ),
    );
  }
}
