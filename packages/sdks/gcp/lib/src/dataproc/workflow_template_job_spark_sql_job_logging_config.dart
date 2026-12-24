// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowTemplateJobSparkSqlJobLoggingConfig({
  /// The per-package log levels for the driver. This may include "root" package name to configure rootLogger. Examples: 'com.google = FATAL', 'root = INFO', 'org.apache = DEBUG'
  final pulumi.Input<Map<String, String>?>? driverLogLevels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'driverLogLevels': ?driverLogLevels};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      driverLogLevels: pulumi.decodeOptionalInput(
        map['driverLogLevels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
