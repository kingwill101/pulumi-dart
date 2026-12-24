// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringInputsBatchTransformInputDatasetFormatCsv({
  /// Indicates if the CSV data has a header.
  final pulumi.Input<bool?>? header,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'header': ?header};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      header: pulumi.decodeOptionalInput(map['header'], pulumi.decodeBool),
    );
  }
}
