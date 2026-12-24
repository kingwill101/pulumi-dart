// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MonitoringScheduleMonitoringScheduleConfigMonitoringJobDefinitionMonitoringInputsBatchTransformInputDatasetFormatJson({
  /// Indicates if the file should be read as a JSON object per line.
  final pulumi.Input<bool?>? line,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'line': ?line};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      line: pulumi.decodeOptionalInput(map['line'], pulumi.decodeBool),
    );
  }
}
