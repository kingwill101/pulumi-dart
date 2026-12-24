// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTopicIngestionDataSourceSettingPlatformLogsSetting({
  /// The minimum severity level of Platform Logs that will be written. If unspecified,
  /// no Platform Logs will be written. Default value: "SEVERITY_UNSPECIFIED" Possible values: ["SEVERITY_UNSPECIFIED", "DISABLED", "DEBUG", "INFO", "WARNING", "ERROR"]
  required final pulumi.Input<String> severity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'severity': severity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
    );
  }
}
